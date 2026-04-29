package ir.iranwash.app.iranwash

import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothSocket
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.OutputStream
import java.util.UUID
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import java.io.ByteArrayOutputStream

import android.util.Log
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.ColorMatrix
import java.io.IOException
import android.graphics.ColorMatrixColorFilter
import android.content.Intent
import android.net.Uri
import java.util.Locale
import android.Manifest
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat

class MainActivity : FlutterActivity() {
    private val CHANNEL = "ir.iranwash.app.iranwash"
    private val LOCATION_CHANNEL = "location_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Bluetooth channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            when (call.method) {
                "getBondedDevices" -> {
                    val adapter = BluetoothAdapter.getDefaultAdapter()
                    val bondedDevices = adapter.bondedDevices
                    val devices = bondedDevices.map {
                        mapOf("name" to it.name, "address" to it.address)
                    }
                    result.success(devices)
                }

                "printText" -> {
                    val address = call.argument<String>("address")
                    val text = call.argument<String>("text")
                    if (address != null && text != null) {
                        try {
                            printText(address, text)
                            result.success("Printed")
                        } catch (e: Exception) {
                            result.error("ERROR", e.message, null)
                        }
                    } else {
                        result.error("INVALID_ARGS", "Address or text is null", null)
                    }
                }
                "printBitmap" -> {
                    val address = call.argument<String>("address")
                    val bytes = call.argument<ByteArray>("imageBytes")
                    if (address != null && bytes != null) {
                        try {
                            val bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.size)
                            Log.d("BluetoothPrinter", "Received bitmap dimensions: ${bitmap.width}px x ${bitmap.height}px")

                            printBitmap(address, bitmap)  // Now address is guaranteed non-null
                            result.success("Printed Bitmap")
                        } catch (e: Exception) {
                            result.error("PRINT_ERROR", e.message, null)
                        }
                    } else {
                        result.error("INVALID_DATA", "Address or image bytes are null", null)
                    }
                }
                
                "testConnection" -> {
                    val address = call.argument<String>("address")
                    if (address != null) {
                        try {
                            testPrinterConnection(address)
                            result.success("Connection OK")
                        } catch (e: Exception) {
                            result.error("CONNECTION_ERROR", e.message, null)
                        }
                    } else {
                        result.error("INVALID_ADDRESS", "Address is null", null)
                    }
                }

                "openNavigationWithChooser" -> {
                    val latitude = call.argument<Double>("latitude")
                    val longitude = call.argument<Double>("longitude")
                    if (latitude != null && longitude != null) {
                        try {
                            openNavigationWithChooser(latitude, longitude)
                            result.success("Navigation intent launched")
                        } catch (e: Exception) {
                            result.error("NAVIGATION_ERROR", e.message, null)
                        }
                    } else {
                        result.error("INVALID_COORDINATES", "Latitude or longitude is null", null)
                    }
                }

                else -> result.notImplemented()
            }
        }

        // Location channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LOCATION_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getCurrentLocation" -> {
                    getCurrentLocation(result)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun printText(address: String, text: String) {
        val adapter = BluetoothAdapter.getDefaultAdapter()
        val device: BluetoothDevice = adapter.getRemoteDevice(address)
        val uuid = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB") // SPP UUID
        val socket: BluetoothSocket = device.createRfcommSocketToServiceRecord(uuid)
        socket.connect()

        val outputStream: OutputStream = socket.outputStream
        val escInit = byteArrayOf(0x1B, 0x40) // ESC @ - initialize
        val lineFeed = byteArrayOf(0x0A)

        outputStream.write(escInit)
        outputStream.write(text.toByteArray(Charsets.UTF_8))
        outputStream.write(lineFeed)
        outputStream.flush()

        outputStream.close()
        socket.close()
    }

    private fun printBitmap(address: String, bitmap: Bitmap) {
        Log.d("BluetoothPrinter", "Starting printBitmap with address: $address")
        val adapter = BluetoothAdapter.getDefaultAdapter() ?: throw Exception("Bluetooth adapter not available")

        // Cancel any ongoing discovery as it can interfere with connection
        adapter.cancelDiscovery()

        val device: BluetoothDevice = adapter.getRemoteDevice(address)
        Log.d("BluetoothPrinter", "Got device: ${device.name}")

        val uuid = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB") // SPP UUID
        var socket: BluetoothSocket? = null
        var outputStream: OutputStream? = null

        try {
            Log.d("BluetoothPrinter", "Creating socket...")

            // SPP-R310 پرینتر معمولاً به روش استاندارد وصل می‌شود
            socket = device.createRfcommSocketToServiceRecord(uuid)

            Log.d("BluetoothPrinter", "Connecting to socket...")

            try {
                socket.connect()
            } catch (connectException: IOException) {
                Log.e("BluetoothPrinter", "Failed to connect with standard method", connectException)

                // Close the socket
                try {
                    socket.close()
                } catch (e: IOException) {
                    Log.e("BluetoothPrinter", "Unable to close socket during connection failure", e)
                }

                // Try alternative connection method with reflection
                Log.d("BluetoothPrinter", "Trying fallback connection method...")
                try {
                    val socketClass = device.javaClass
                    val paramTypes = arrayOf<Class<*>>(Integer.TYPE)
                    val m = socketClass.getMethod("createRfcommSocket", *paramTypes)
                    socket = m.invoke(device, 1) as BluetoothSocket
                    socket.connect()
                    Log.d("BluetoothPrinter", "Connected with fallback method")
                } catch (e: Exception) {
                    Log.e("BluetoothPrinter", "Fallback connection method failed", e)
                    throw IOException("Couldn't establish Bluetooth connection")
                }
            }

            Log.d("BluetoothPrinter", "Socket connected")

            // افزایش زمان انتظار برای آماده شدن پرینتر
            Thread.sleep(100) // افزایش از 50 به 100

            outputStream = socket.outputStream
            Log.d("BluetoothPrinter", "Got output stream")

            // ارسال دستور راه‌اندازی مجدد پرینتر و پاک‌سازی بافر
            Log.d("BluetoothPrinter", "Sending init command")
            val escInit = byteArrayOf(0x1B, 0x40) // ESC @ - initialize printer
            outputStream.write(escInit)
            outputStream.flush()

            // افزایش زمان انتظار برای پردازش دستور
            Thread.sleep(100) // افزایش از 50 به 100

            // Convert and send the image
            Log.d("BluetoothPrinter", "Converting bitmap to ESC commands")
            val imageData = convertBitmapToESC(bitmap)
            Log.d("BluetoothPrinter", "Sending image data, size: ${imageData.size} bytes")

            // بررسی وضعیت کانکشن قبل از ارسال
            if (!socket.isConnected) {
                throw IOException("Socket disconnected before sending image data")
            }

            // Send image data in chunks to prevent buffer overflows
            // بهینه‌سازی اندازه چانک و کاهش زمان تأخیر برای سرعت بیشتر
            val CHUNK_SIZE = 1024 // برگشت به 1024 برای اطمینان از پایداری
            var offset = 0
            var chunkCount = 0
            val totalChunks = (imageData.size + CHUNK_SIZE - 1) / CHUNK_SIZE
            
            Log.d("BluetoothPrinter", "Sending ${imageData.size} bytes in $totalChunks chunks")
            
            while (offset < imageData.size) {
                // بررسی وضعیت کانکشن در هر chunk
                if (!socket.isConnected) {
                    throw IOException("Socket disconnected during chunk $chunkCount")
                }
                
                val chunkSize = Math.min(CHUNK_SIZE, imageData.size - offset)
                outputStream.write(imageData, offset, chunkSize)
                outputStream.flush()
                offset += chunkSize
                chunkCount++
                
                Log.d("BluetoothPrinter", "Sent chunk $chunkCount/$totalChunks (${chunkSize} bytes)")
                
                // افزایش زمان انتظار برای اطمینان از ارسال کامل
                Thread.sleep(100) // افزایش از 50 به 80 میلی‌ثانیه
            }
            
            Log.d("BluetoothPrinter", "All chunks sent successfully")
            
            // انتظار بیشتر برای پردازش کامل داده‌ها
            Thread.sleep(200)

            // ارسال خط فید اضافی در پایان چاپ (کاهش فاصله)
            Log.d("BluetoothPrinter", "Sending final line feeds")
            val lineFeed = byteArrayOf(0x0A) // فقط یک خط فید
            outputStream.write(lineFeed)
            
            // ارسال دستور فید بدون برش (کاهش فاصله)
            Log.d("BluetoothPrinter", "Sending feed command")
            val feedAndCut = byteArrayOf(0x1D, 0x56, 0x00) // GS V 0 - فقط فید بدون برش
            outputStream.write(feedAndCut)

            // اضافه کردن دستور برای اطمینان از تکمیل چاپ (کاهش فاصله)
            Log.d("BluetoothPrinter", "Sending print completion command")
            val printComplete = byteArrayOf(0x1B, 0x64, 0x01) // ESC d 1 - فید 1 خط
            outputStream.write(printComplete)

            Log.d("BluetoothPrinter", "Flushing final data")
            outputStream.flush()
            Log.d("BluetoothPrinter", "Print completed successfully")

            // افزایش زمان انتظار برای اطمینان از تکمیل چاپ
            Log.d("BluetoothPrinter", "Waiting for printer to finish processing...")
            Thread.sleep(1000) // افزایش از 200 به 1000 میلی‌ثانیه
            
            Log.d("BluetoothPrinter", "Print job should be completed now")
        } catch (e: Exception) {
            Log.e("BluetoothPrinter", "Error in printBitmap", e)
            throw e
        } finally {
            // Clean up resources
            Log.d("BluetoothPrinter", "Cleaning up resources")
            try {
                outputStream?.close()
                Log.d("BluetoothPrinter", "Output stream closed")
            } catch (e: Exception) {
                Log.e("BluetoothPrinter", "Error closing output stream", e)
            }

            try {
                socket?.close()
                Log.d("BluetoothPrinter", "Socket closed")
            } catch (e: Exception) {
                Log.e("BluetoothPrinter", "Error closing socket", e)
            }
        }
    }

    private fun convertBitmapToESC(bitmap: Bitmap): ByteArray {
        // تنظیم عرض حداکثر برای پرینتر SPP-R310 (معادل 8 سانتی)
        val maxWidth = 576 // عرض استاندارد برای پرینتر 8 سانتی

        // تغییر سایز تصویر با حفظ نسبت ابعاد
        val scaledBitmap = if (bitmap.width > maxWidth) {
            val ratio = maxWidth.toFloat() / bitmap.width.toFloat()
            val newHeight = (bitmap.height * ratio).toInt()
            Bitmap.createScaledBitmap(bitmap, maxWidth, newHeight, true)
        } else {
            bitmap
        }

        // استفاده از تصویر اصلی بدون فشرده‌سازی اضافی ارتفاع
        val optimizedBitmap = scaledBitmap

        // تبدیل به تصویر سیاه‌وسفید با دیترینگ برای کیفیت بهتر
        val width = optimizedBitmap.width
        val height = optimizedBitmap.height
        
        Log.d("BluetoothPrinter", "Optimized image dimensions: ${width}px x ${height}px")
        
        val grayBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(grayBitmap)
        val paint = Paint()
        val colorMatrix = ColorMatrix()
        colorMatrix.setSaturation(0f)
        paint.colorFilter = ColorMatrixColorFilter(colorMatrix)
        canvas.drawBitmap(optimizedBitmap, 0f, 0f, paint)

        // ایجاد دستورات ESC/POS برای پرینتر
        val result = ByteArrayOutputStream()

        // دستور ESC @ برای راه‌اندازی مجدد پرینتر
        result.write(byteArrayOf(0x1B, 0x40))
        
        // تنظیم حالت چاپ برای پرینتر SPP-R310
        result.write(byteArrayOf(0x1B, 0x21, 0x00)) // حالت نرمال
        
        // تنظیم فاصله خطوط برای حفظ نسبت ابعاد تصویر
        result.write(byteArrayOf(0x1B, 0x33, 0x18)) // فاصله خط 24 نقطه (3 * 8)
        
        // تنظیم وضوح چاپ برای تصویر بهتر
        result.write(byteArrayOf(0x1D, 0x4C, 0x00, 0x00)) // تنظیم حاشیه چپ

        // از دستور GS v 0 برای چاپ تصویر استفاده می‌کنیم
        // که برای پرینترهای حرارتی مناسب‌تر است
        result.write(0x1D) // GS
        result.write(0x76) // v
        result.write(0x30) // 0
        result.write(0x00) // حالت نرمال

        // محاسبه تعداد بایت‌های موردنیاز برای هر خط
        val bytesPerLine = (width + 7) / 8

        // ارسال عرض و ارتفاع تصویر (2 بایت برای هرکدام)
        result.write(bytesPerLine % 256) // xL (عرض - بایت کم‌اهمیت)
        result.write(bytesPerLine / 256) // xH (عرض - بایت پراهمیت)
        result.write(height % 256) // yL (ارتفاع - بایت کم‌اهمیت)
        result.write(height / 256) // yH (ارتفاع - بایت پراهمیت)

        // آستانه برای تشخیص سیاه/سفید (بهینه‌سازی برای کیفیت بهتر)
        val threshold = 180 // کاهش آستانه برای جزئیات بیشتر

        // پردازش پیکسل‌ها و تبدیل به باینری
        for (y in 0 until height) {
            for (x in 0 until width step 8) {
                var value = 0

                // پردازش 8 پیکسل در هر بایت
                for (b in 0 until 8) {
                    val xPos = x + b
                    if (xPos < width) {
                        val pixel = grayBitmap.getPixel(xPos, y)

                        // محاسبه روشنایی (مقدار خاکستری)
                        val red = (pixel shr 16) and 0xff
                        val green = (pixel shr 8) and 0xff
                        val blue = pixel and 0xff
                        val luminance = (0.299 * red + 0.587 * green + 0.114 * blue).toInt()

                        // اگر پیکسل تیره باشد، بیت مربوطه را 1 می‌کنیم
                        if (luminance < threshold) {
                            value = value or (0x80 shr b)
                        }
                    }
                }

                result.write(value)
            }
        }

        // اضافه کردن خط فید برای فاصله بعد از چاپ (کاهش فاصله)
        for (i in 0 until 1) {
            result.write(0x0A) // LF (Line Feed)
        }

        val finalData = result.toByteArray()
        Log.d("BluetoothPrinter", "Final ESC/POS data size: ${finalData.size} bytes")
        
        return finalData
    }

    private fun testPrinterConnection(address: String) {
        Log.d("BluetoothPrinter", "Testing connection to: $address")
        val adapter = BluetoothAdapter.getDefaultAdapter() ?: throw Exception("Bluetooth adapter not available")
        adapter.cancelDiscovery()

        val device: BluetoothDevice = adapter.getRemoteDevice(address)
        val uuid = UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")
        var socket: BluetoothSocket? = null

        try {
            socket = device.createRfcommSocketToServiceRecord(uuid)
            socket.connect()
            
            if (socket.isConnected) {
                Log.d("BluetoothPrinter", "Connection test successful")
                // ارسال یک دستور ساده برای تست
                val outputStream = socket.outputStream
                val testCommand = byteArrayOf(0x1B, 0x40) // ESC @ - initialize
                outputStream.write(testCommand)
                outputStream.flush()
                Thread.sleep(100)
            } else {
                throw Exception("Failed to establish connection")
            }
        } finally {
            try {
                socket?.close()
                Log.d("BluetoothPrinter", "Test connection closed")
            } catch (e: Exception) {
                Log.e("BluetoothPrinter", "Error closing test connection", e)
            }
        }
    }

    private fun openNavigationWithChooser(latitude: Double, longitude: Double) {
        val geoUri = String.format(Locale.US, "geo:%.8f,%.8f", latitude, longitude)
        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(geoUri))
        startActivity(Intent.createChooser(intent, "لطفا یکی از برنامه ها را انتخاب کنید"))
    }

    private fun getCurrentLocation(result: io.flutter.plugin.common.MethodChannel.Result) {
        try {
            // بررسی مجوزهای location
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED &&
                ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_COARSE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
                result.error("PERMISSION_DENIED", "Location permission not granted", null)
                return
            }

            val locationManager = getSystemService(LOCATION_SERVICE) as LocationManager
            
            // بررسی اینکه آیا GPS فعال است
            if (!locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) && 
                !locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)) {
                result.error("LOCATION_DISABLED", "Location services are disabled", null)
                return
            }

            var bestLocation: Location? = null
            var bestAccuracy = Float.MAX_VALUE

            // دریافت آخرین موقعیت شناخته شده از GPS
            if (locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER)) {
                val gpsLocation = locationManager.getLastKnownLocation(LocationManager.GPS_PROVIDER)
                if (gpsLocation != null && gpsLocation.accuracy < bestAccuracy) {
                    bestLocation = gpsLocation
                    bestAccuracy = gpsLocation.accuracy
                }
            }

            // دریافت آخرین موقعیت شناخته شده از Network
            if (locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)) {
                val networkLocation = locationManager.getLastKnownLocation(LocationManager.NETWORK_PROVIDER)
                if (networkLocation != null && networkLocation.accuracy < bestAccuracy) {
                    bestLocation = networkLocation
                    bestAccuracy = networkLocation.accuracy
                }
            }

            if (bestLocation != null) {
                val locationData = mapOf(
                    "latitude" to bestLocation.latitude,
                    "longitude" to bestLocation.longitude,
                    "accuracy" to bestLocation.accuracy,
                    "altitude" to (bestLocation.altitude),
                    "heading" to (bestLocation.bearing),
                    "speed" to (bestLocation.speed),
                    "speedAccuracy" to (bestLocation.speedAccuracyMetersPerSecond),
                    "altitudeAccuracy" to (bestLocation.verticalAccuracyMeters),
                    "headingAccuracy" to (bestLocation.bearingAccuracyDegrees)
                )
                result.success(locationData)
                Log.d("LocationChannel", "Location retrieved: ${bestLocation.latitude}, ${bestLocation.longitude}")
            } else {
                result.error("NO_LOCATION", "No location available", null)
            }
        } catch (e: Exception) {
            Log.e("LocationChannel", "Error getting location", e)
            result.error("LOCATION_ERROR", e.message, null)
        }
    }
}