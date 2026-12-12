# Keep Room database implementations (e.g., WorkManager's WorkDatabase_Impl) under R8 full mode (AGP 9.x)
-keep class * extends androidx.room.RoomDatabase { *; }
-keep @androidx.room.Entity class * { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keepclassmembers class * extends androidx.room.RoomDatabase {
    <init>(...);
}
