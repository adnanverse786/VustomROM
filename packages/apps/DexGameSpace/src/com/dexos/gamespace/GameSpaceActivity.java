package com.dexos.gamespace;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.widget.ArrayAdapter;
import android.widget.ListView;

import java.util.ArrayList;
import java.util.List;

public class GameSpaceActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_game_space);

        ListView gameList = findViewById(R.id.game_list);
        PackageManager pm = getPackageManager();
        Intent query = new Intent(Intent.ACTION_MAIN, null);
        query.addCategory(Intent.CATEGORY_LAUNCHER);

        List<String> games = new ArrayList<>();
        pm.queryIntentActivities(query, 0).forEach(info -> {
            String packageName = info.activityInfo.packageName;
            String label = info.loadLabel(pm).toString();
            if (packageName.contains("game") || label.toLowerCase().contains("game")) {
                games.add(label + " (" + packageName + ")");
            }
        });

        if (games.isEmpty()) {
            games.add(getString(R.string.no_games));
        }

        gameList.setAdapter(new ArrayAdapter<>(this, android.R.layout.simple_list_item_1, games));
    }
}
