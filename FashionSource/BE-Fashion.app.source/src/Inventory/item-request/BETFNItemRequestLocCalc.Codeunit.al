codeunit 5079301 "BET FN Item Request Loc Calc" implements "BET FN Item Request Location"
{
    Access = Public;
    Permissions = tabledata "BET FN Item Request Setup" = r,
                      tabledata "BET FN Location Group" = r,
                      tabledata "BET FN Trans Order Rejection" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r;

    /// <summary>
    /// Gets the Location from where the item will be transferred.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The item request line with an item variant</param>
    /// <returns>The transfer-from location code</returns>
    procedure GetTransferFromCode(BETFNItemRequestLine: Record "BET FN Item Request Line") LocationCode: Code[10]
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNLocationGroup: Record "BET FN Location Group";
        Location: Record Location;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LocationWithHighestAvailability: Code[10];
        HighestAvailability: Decimal;
        ImmediateAvailableQty: Decimal;
        LocationFilter: Text;
    begin

        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Availability Location Group" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Item Request Setup", BETFNItemRequestSetup.FieldNo("Availability Location Group"));

        LocationFilter := BETFNLocationGroup.GetLocationFilter(BETFNItemRequestSetup."Availability Location Group", CompanyName());

        // find location with highest availability that has not rejected a transfer order
        Location.Reset();
        Location.SetFilter(Code, LocationFilter);

        HighestAvailability := 0;

        if Location.FindSet() then
            repeat
                if (Location.Code <> BETFNItemRequestLine."Location Code") and (Location.Code <> BETFNItemRequestLine."Transfer-from Code") then begin // skip own location and current transfer-from
                    ImmediateAvailableQty := GetAvailabilityForLocation(BETFNItemRequestLine, Location.Code);

                    if (ImmediateAvailableQty > HighestAvailability) and ItemVariantNotRejectedFromLocation(BETFNItemRequestLine, Location.Code, BETFNItemRequestSetup."Rejection Date Formula") then begin
                        HighestAvailability := ImmediateAvailableQty;
                        LocationWithHighestAvailability := Location.Code;
                    end;
                end;
            until Location.Next() = 0;

        exit(LocationWithHighestAvailability);
    end;

    /// <summary>
    /// Check availability for an item variant on a location.
    /// Returns the immediate available quantity.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The requested item</param>
    /// <param name="LocationCode">The requested location</param>
    /// <returns>The immediate available quantity.</returns>
    local procedure GetAvailabilityForLocation(BETFNItemRequestLine: Record "BET FN Item Request Line"; LocationCode: Code[10]): Decimal
    var
        ItemVariant_LT: Record "Item Variant";
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        RequirementDate: Date;
        DecimalBuffer: Decimal;
    begin
        ItemVariant_LT.Get(BETFNItemRequestLine."Item No.", BETFNItemRequestLine."Variant Code");
        RequirementDate := BETFNItemRequestLine."Order Date";

        DecimalBuffer := BETFNAvailabilityCalcMgt.GetVariantAvailability(ItemVariant_LT, RequirementDate, LocationCode);
        if DecimalBuffer < 0 then
            DecimalBuffer := 0;

        exit(DecimalBuffer);
    end;

    /// <summary>
    /// Locations who have already rejected transfer orders will not be taken into account when they are reassigned.
    /// </summary>
    /// <param name="BETFNItemRequestLine"></param>
    /// <param name="LocationCode">Location code that is checked for previous rejections.</param>
    /// <param name="FormulaRejectedByShop"></param>
    /// <returns>true if item variant has not been rejected by the location.</returns>
    local procedure ItemVariantNotRejectedFromLocation(BETFNItemRequestLine: Record "BET FN Item Request Line"; LocationCode: Code[10]; FormulaRejectedByShop: DateFormula): Boolean
    var
        BETFNTransOrderRejection: Record "BET FN Trans Order Rejection";
        QtyHasBeenRejectedByLocation: Boolean;
        DateTimeField: DateTime;
    begin
        QtyHasBeenRejectedByLocation := false;

        BETFNTransOrderRejection.Reset();
        BETFNTransOrderRejection.SetCurrentKey("Item No.", "Variant Code", "Location Code");
        BETFNTransOrderRejection.SetRange("Source Document Type", BETFNTransOrderRejection."Source Document Type"::"Item Request");
        BETFNTransOrderRejection.SetRange("Item No.", BETFNItemRequestLine."Item No.");
        BETFNTransOrderRejection.SetRange("Variant Code", BETFNItemRequestLine."Variant Code");
        BETFNTransOrderRejection.SetRange("Location Code", LocationCode);
        BETFNTransOrderRejection.SetRange(Exlude, false);
        if Format(FormulaRejectedByShop) <> '' then begin
            DateTimeField := CreateDateTime(CalcDate(FormulaRejectedByShop, WorkDate()), 0T);
            BETFNTransOrderRejection.SetFilter(BETFNTransOrderRejection.SystemCreatedAt, '>%1', DateTimeField);
        end;
        if BETFNTransOrderRejection.FindSet(true) then
            repeat
                if BETFNTransOrderRejection.Quantity > BETFNItemRequestLine."Outstanding Quantity" then
                    QtyHasBeenRejectedByLocation := true
            until BETFNTransOrderRejection.Next() = 0;

        if QtyHasBeenRejectedByLocation then
            exit(false)
        else
            exit(true);
    end;
}