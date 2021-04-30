How to merge Tempo Disc sensor data into GPX Files
==================================================

2021-04-30

Blue Maestro (https://bluemaestro.com) makes sensors that report temperature, humidity,
and/or pressure to your phone over bluetooth. They can report in real-time and also log
the data to their internal storage so that you can download the data at a future time.

This document focuses on the Tempo Disc 4-in-1 Bluetooth Sensor Logger because it includes
an accurate pressure sensor (barometer). This data can be converted to elevation data and
used to improve the elevation data in your GPX file.

The Blue Maestro Pebble sensor also includes a pressure sensor and should be able to be
used in a similar manner.

## Contents
*   [How to turn the Tempo Disc On and Off](#how-to-turn-the-tempo-disc-on-and-off)
*   [Install the Tempo Plus 2 App](#install-the-tempo-plus-2-app)
*   [Install GPXAnalyzer](#install-gpxanalyzer)
*   [Configure your Tempo Disc sensor](#configure-your-tempo-disc-sensor)
*   [Collect Tempo Disc and GPS data](#collect-tempo-disc-and-gps-data)
*   [Upload data to your computer](#upload-data-to-your-computer)
*   [Merge the Tempo Disc data into the GPX file](#merge-the-tempo-disc-data-into-the-gpx-file)

## How to turn the Tempo Disc On and Off

To turn the Tempo Disc sensor on, press and release the purple button.
You do not need to hold the button down, just press for a short time.
If you look in through the vent holes the green LED will flash briefly.
It will flash once if the device is turning on.
It will flash 3 times of the device is already on (it remains on).

To turn the Tempo Disc sensor off, first close the Tempo Plus 2 app on your phone.
If the app is connected to the device it can prevent the device from turning off.
Then press and hold the purple button.
Look through the vent holes and after about 6 seconds the green LED will flash.
It will continue flashing until you release the button.
If it only flashes once that means the device is connected to your phone or other device,
and is not turning off.

![Tempo Disc side view](Images\TempoDiscSideView.png)

Tempo Disc side view showing vent holes

In most applications people leave the Tempo Disc turned on more or less all the time.
The expected battery lifetime is about 1 year.
However in our case we will be shortening the sample rate to once every 10 seconds.
This reduces battery life to about 1 month.
Therefore I normally turn the device on only when I am using it, and turn it off at other
times.

When you turn on the Tempo Disc sensor it reboots. With older firmware versions it will lose
its configuration and all stored data (log files). With newer firmware versions it will remember the
configuration and log files, but the timestamps on the data before rebooting are
lost, so when you download the logs they will have incorrect timestamps.

**You must set the sample rate after each turn-on.** This will ensure that the sample rate
is correct and will erase any old log files.


## Install the Tempo Plus 2 App

Install the Tempo Plus 2 app on your phone.
You will use this app to configure your device, and to download log files from the device
to your phone.

Download the Tempo Plus 2 app (by Blue Maestro) from the Google Play store
(Android) or the App Store (iPhone). Install it as usual.

To test the app an your phone:

*   Turn on your Tempo Disc sensor device.
*   Enable bluetooth and location services on your phone.
*   Run the Tempo Plus 2 app.

The screen will show your device.

![Tempo Plus 2 Devices Page](Images\TP2Screenshot_DevicesPage.png)

If you do not see your device listed, make sure the device is turned on and is close by.
Make sure your phone's bluetooth is turned on. You do not need to "pair" your phone with
the device&mdash;the Tempo Disc broadcasts the data over bluetooth, and pairing is not
necessary.


## Install GPXAnalyzer

Install the GPXAnalyzer program on your computer.

### Windows

For Windows 10, you can download an installer program from

        https://github.com/dmcclimans/GPXAnalyzer/releases/latest

### Mac and Linux

For Mac and Linux users, there is no pre-built installer.
If you have a reasonably recent version of Python installed are familiar with running python
programs, you can download the `GPXAnalyzer.py` and `GPXAnalyze.py` files from

        https://github.com/dmcclimans/GPXAnalyzer

and run the `GPXAnalyzer.py` script. You will need to install several "packages" using

        pip install <package-name>

The required packages are:

        gpxpy
        PiSimpleGUI
        seaborn
        lxml
        pytz
        tzlocal


## Configure your Tempo Disc sensor

The Tempo Disc sensor defaults to logging data once an hour. That might be useful if you
are tracking changes to the weather, but we will need much more frequent sampling if we
want to use the pressure data to measure elevation (altitude).

The specifications for the Tempo Disc sensor say the minimum sample period is once per
minute. Even this is slower than we would like. In conversation with support people at
Tempo Disc, they said they had successfully tested down to 20 seconds, but that the device
might not keep up with shorter sample intervals.

In my own testing I found that 10 second intervals worked fine, but that 5 second
intervals failed.
At 5 seconds the device would appear to work, and would produced log files that had
time stamps with 5 second intervals, but by comparing with other devices it was clear that
the actual sample interval was about 6 seconds.
I settled on 10 second intervals as the fastest reliable sample interval.

One problem with using 10 second sample intervals is that it shortens your battery life.
My testing shows that the battery lasts about 1 month of continuous logging when using 10
second intervals.
To get longer battery life you can turn the device off when you are not using it.

When you turn the device off and back on, the Tempo Disc will reboot when you turn.
With older firmware versions it will lose its configuration and all stored data (log files).
With newer firmware versions it will remember the configuration and log files), but the
timestamps on the data before rebooting are lost, so when you download the logs they will
have incorrect timestamps.

To avoid problems, **you must set the sample rate after each turn-on.**
This will ensure that the sample rate is correct and will erase any old log files.

To set the sample interval:
*   Run the Tempo Plus 2 app.
*   Tap the device to get to the device download screen.
*   Tap the "Edit" button next to "Device settings".
*   Tap the "Edit" button next to "Logging interval".
*   Enter the desired sample interval (10) and tap OK.
*   Wait for the app to acknowledge the change.


## Collect Tempo Disc and GPS data

The next step is to take a hike, go for a bike ride, or do whatever you want to do while
you collect Tempo Disc and GPS data.

*   Turn on your Tempo Disc device.
*   Use the Tempo Plus 2 app on your phone to configure the Tempo Disc device for 10 second
    sampling.
*   Turn on your GPS device.
    This can be an app on your phone (I currently use Orux Maps on Android), or a separate
    GPS device.
*   Go for a hike! (or bike ride, or whatever).


## Upload data to your computer

When you have finished your activity, you need to upload the date from your GPS device and
your Tempo Disc device to your computer.

You should do this soon after finishing your activity. The Tempo Disc stores 6000 data
points before it starts overwriting old data. If you have set your sample interval to 10
seconds, this represents hours and 20 minutes. You need to at least up load this data from
the device to your phone before that time elapses.

1.  Upload the Tempo Disc data from the device to your phone.

    a.  Run the Tempo Plus 2 app.
    b.  Click on the device
    c.  Click the Download button
    d.  Wait for the download to complete

2.  Transfer the Tempo Disc data from your phone to your computer

    The procedure for this will vary depending on your phone, but for my phone running
    Android 10 it looks like this:

    a.  Connect your phone to your computer using a USB cable.
    b.  Change the USBPreferences on your phone to allow File Transfer
    c.  On your computer navigate to

                <phone>/Internal shared storage/Android/data/com.bluemaestro.tempo_plus_2/files

    d.  Copy the data file from your phone to your computer. The file will be named
        something like:

                DB43763D_1613780623307_log.csv

3.  Transfer the GPX file from your device to your computer.

    The procedure for this will vary quite a bit depending on what type of device you are using.

    a.  You may need to "save" or "export" your track to save it as a GPX file. Or, this
        step may happen automatically depending on your device and how you have it configured.
    b.  Connect your device to your computer.
    c.  On your computer navigate to the gpx file and copy it to your computer.

##  Merge the Tempo Disc data into the GPX file

Run the GPXAnalyzer program to merge the Tempo Disc elevation (and optionally,
temperature) data into the GPX file.

The GPXAnalyzer window will look something like this:

![GPXAnalyzer main window](Images\GPXAnalyzerWindow.png)

1.  Specify the GPX file from your GPS devices as the input file, and the CSV file from
    your Tempo Disc device as the Sensor File.

2.  In most cases you should use calibration method C (Linear fit in 1 hour sections).

3.  Specify an output file name suffix. This suffix will be appended to the input file
    name to create the output file. I usually use "_TD" as the suffix, to indicate that
    the data in the output GPX file has been updated with the data from the Tempo Disc
    sensors.
