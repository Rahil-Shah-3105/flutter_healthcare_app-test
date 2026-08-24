package com.thealphamerc.flutter_healthcare_app;

import androidx.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugins.GeneratedPluginRegistrant;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class MainActivity extends FlutterActivity {
private static final Logger log = LoggerFactory.getLogger(MainActivity.class);
  @Override
  public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
	log.debug(">>> Entering configureFlutterEngine(flutterEngine={})", flutterEngine);
    GeneratedPluginRegistrant.registerWith(flutterEngine);
	log.debug("<<< Exiting configureFlutterEngine(flutterEngine={})", flutterEngine);
  }
}
