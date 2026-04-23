/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138712 "BET FN Location Functions"
{
    Access = Public;
    Permissions = tabledata Location = rm;

    /// <summary>
    /// ValidateShortcutDimCode_FN.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    /// <param name="FieldNumber_P">Integer.</param>
    /// <param name="ShortcutDimCode_P">VAR Code[20].</param>
    procedure ValidateShortcutDimCode_FN(var Location_PT: Record Location; FieldNumber_P: Integer; var ShortcutDimCode_P: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // Übernommen aus TAB14
        DimMgt_LC.ValidateDimValueCode(FieldNumber_P, ShortcutDimCode_P);
        DimMgt_LC.SaveDefaultDim(Database::Location, Location_PT.Code, FieldNumber_P, ShortcutDimCode_P);
        Location_PT.Modify();
    end;

    procedure CheckTypeChangeAllowed_FN(var Location: Record "Location"; xLocation: Record "Location")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        TypeChangeNotAllowedErr: Label 'Changing Type is not allowed, because they are open item entries in location %1.', Comment = '%1';
    begin
        if xLocation."BET FN Type" <> Location."BET FN Type" then begin
            ItemLedgerEntry.SetCurrentKey("Lot No.", "Item No.", "Location Code", Open);
            ItemLedgerEntry.SetFilter("Lot No.", '<>%1', '');
            ItemLedgerEntry.SetRange("Location Code", Location.Code);
            ItemLedgerEntry.SetRange(Open, true);
            if not ItemLedgerEntry.IsEmpty() then
                Error(TypeChangeNotAllowedErr, Location.Code);
        end;
    end;

    procedure ValidateDeliverWithInTransit_FN(var Location: Record Location)
    var
        NoTransitLocation: Record Location;
        TransitLocation: Record Location;
        TransferRoute: Record "Transfer Route";
        ConfirmManagement: Codeunit "Confirm Management";
        TransitLocationString: Code[10];
        CreateTransitLocationQst: Label 'Create Transit Location %1?', Comment = '%1';
    begin
        if Location."BET FN Deliver With IN Transt" then begin
            Location.TestField("Use As In-Transit", false);
            TransitLocationString := CopyStr(Location.Code, 1, 9) + '#';
            if TransitLocation.Get(TransitLocationString) then
                TransitLocation.TestField("Use As In-Transit")
            else
                if ConfirmManagement.GetResponse(StrSubstNo(CreateTransitLocationQst, TransitLocationString), true) then begin
                    TransitLocation.Reset();
                    TransitLocation.Init();
                    TransitLocation := Location;
                    TransitLocation.Code := TransitLocationString;
                    TransitLocation.Name := 'TRANSIT ' + CopyStr(Location.Name, 1, 22);
                    TransitLocation."Use As In-Transit" := true;
                    TransitLocation."BET FN Deliver With IN Transt" := false;
                    TransitLocation."BET FN Shop" := false;
                    TransitLocation."BET FN Ranking" := 0;
                    TransitLocation.Insert();
                end;
            TransferRoute.Reset();
            TransferRoute.SetRange("Transfer-to Code", Location.Code);
            TransferRoute.DeleteAll();
            TransferRoute.Reset();

            NoTransitLocation.Reset();
            NoTransitLocation.SetRange("Use As In-Transit", false);
            NoTransitLocation.SetFilter(Code, '<>%1', Location.Code);
            if NoTransitLocation.Find('-') then
                repeat
                    TransferRoute.Reset();
                    TransferRoute.Init();
                    TransferRoute."Transfer-from Code" := NoTransitLocation.Code;
                    TransferRoute."Transfer-to Code" := Location.Code;
                    TransferRoute."In-Transit Code" := TransitLocation.Code;
                    TransferRoute.Insert();
                until NoTransitLocation.Next() = 0;
        end else begin
            TransferRoute.Reset();
            TransferRoute.SetRange("Transfer-to Code", Location.Code);
            TransferRoute.DeleteAll();
            TransferRoute.Reset();
        end;
    end;

    procedure ValidateAdviceDefaultTargetLoc_FN(var Location: Record "Location")
    var
        Location_LT: Record Location;
        CannotBeErr: Label 'cannot be %1.', Comment = '%1';
    begin
        if Location."BET FN Advice Def Target Loc" = Location.Code then
            Location.FieldError("BET FN Advice Def Target Loc", StrSubstNo(CannotBeErr, Location.Code));
        if Location."BET FN Advice Def Target Loc" <> '' then begin
            Location_LT.Get(Location."BET FN Advice Def Target Loc");
            Location_LT.TestField("BET FN Advice Location", false);
        end;

        Location."BET FN Advice Location" := Location."BET FN Advice Def Target Loc" <> '';
    end;

    procedure ValidateAttachedCompany_FN(var Location: Record "Location")
    var
        Company: Record Company;
        ItemLedgerEntry: Record "Item Ledger Entry";
        LocationCannotBeAssignedToCompanyErr: Label 'Location %1 can not be assigned to the company %2 since this location is already has item ledger entries in company %3.', Comment = '%1, %2, %3';
    begin
        if Location."BET FN Attached To Company" <> '' then begin
            Company.FindSet();
            repeat
                if Company.Name <> Location."BET FN Attached To Company" then
                    if ItemLedgerEntry.ChangeCompany(Company.Name) then begin
                        ItemLedgerEntry.Reset();
                        ItemLedgerEntry.SetCurrentKey("Entry Type", "Location Code");
                        ItemLedgerEntry.SetRange("Location Code", Location.Code);
                        if not ItemLedgerEntry.IsEmpty() then
                            Error(LocationCannotBeAssignedToCompanyErr, Location.Code, Location."BET FN Attached To Company", Company.Name);
                    end;
            until Company.Next() = 0;
        end;
    end;

    procedure BETFNUpdateLocationCategoryId(var Location: Record "Location")
    var
        BETFNLocationAttrCategory: Record "BET FN Location Attr Category";
        GraphMgtGeneralTools: Codeunit "Graph Mgt - General Tools";
    begin
        if Location.IsTemporary() then
            exit;

        if not GraphMgtGeneralTools.IsApiEnabled() then
            exit;

        if Location."BET FN Location Category Code" = '' then begin
            Clear(Location."BET FN Location Category Id");
            exit;
        end;

        if not BETFNLocationAttrCategory.Get(Location."BET FN Location Category Code") then
            exit;

        Location."BET FN Location Category Id" := BETFNLocationAttrCategory.SystemId;
    end;

    procedure DeleteLocationAttributeMappings_FN(var Location: Record "Location")
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.Reset();
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, Location.Code);
        LocationAttributeValueMapping.DeleteAll();
    end;
}

