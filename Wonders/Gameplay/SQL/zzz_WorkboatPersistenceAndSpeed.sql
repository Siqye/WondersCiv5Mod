UPDATE Builds
SET Kill = 0,
    Time = (SELECT Time FROM Builds WHERE Type = 'BUILD_FARM')
WHERE Type = 'BUILD_FISHING_BOATS';
