#!/bin/bash
awk '
/    public async Task GenericDataController_WithBlockedTable_ReturnsForbid\(string tableName\)/ {
    print
    print "    {"
    print "        var options = new DbContextOptionsBuilder<BikeapelagoDbContext>()"
    print "            .UseInMemoryDatabase(databaseName: \"TestDatabase\")"
    print "            .Options;"
    print "        await using var context = new BikeapelagoDbContext(options);"
    print "        var controller = new GenericDataController(context);"
    print ""
    print "        var result = await controller.GetList(tableName, 1, 30);"
    print ""
    print "        Assert.IsType<ForbidResult>(result);"
    print "    }"
    in_test = 1
    next
}
in_test {
    if (/^\s*\}\s*$/) {
        in_test = 0
    }
    next
}
{ print }
' ./api.Tests/Unit/AdminControllersValidationTests.cs > temp.cs && mv temp.cs ./api.Tests/Unit/AdminControllersValidationTests.cs
