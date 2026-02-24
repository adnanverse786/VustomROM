package com.dexos.shutter;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.provider.MediaStore;
import android.widget.Toast;

public class ShutterActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        Intent cameraIntent = new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA);
        if (cameraIntent.resolveActivity(getPackageManager()) != null) {
            startActivity(cameraIntent);
            Toast.makeText(this, getString(R.string.quick_capture_opened), Toast.LENGTH_SHORT).show();
        } else {
            Toast.makeText(this, getString(R.string.no_camera_app), Toast.LENGTH_LONG).show();
        }
        finish();
    }
}
