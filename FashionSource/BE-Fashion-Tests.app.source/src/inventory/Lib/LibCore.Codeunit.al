namespace BeTerna.Fashion.Test.Inventory;
codeunit 92096 "Lib Core"
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";

    /// <summary>
    /// Create a new BET FN Order Type record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="BETFNOrderTypeType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; BETFNOrderTypeType: Option "Purchase","Sale"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        BETFNOrderType.Init();
        BETFNOrderType.Type := BETFNOrderTypeType;
        BETFNOrderType.Code := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo(Type), Database::"BET FN Order Type");
        BETFNOrderType."Check Availability" := CheckAvailability;
        BETFNOrderType."Check Season Colours" := CheckSeasonColours;
        BETFNOrderType.Description := LibraryUtility.GenerateRandomText(30);
        BETFNOrderType.Insert();
    end;
}