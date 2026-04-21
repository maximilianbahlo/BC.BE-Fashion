/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079474 "BET FN Production BOM Hd Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Purchase Component Line" = r;

    /// <summary>
    /// OnAfterValidateStatus_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Header".</param>
    /// <param name="XRec">VAR Record "Production BOM Header".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateStatus_FN(var Rec: Record "Production BOM Header"; var XRec: Record "Production BOM Header"; CurrFieldNo: Integer)
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LinesExistsMsg: Label 'This BOM exists in purchase lines as purchase component line.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        //Change Status from Certified then Check
        if not ((Rec.Status <> Rec.Status::Certified) and (XRec.Status = XRec.Status::Certified)) then
            exit;

        BETFNPurchaseComponentLine.Reset();
        //isempty doesnt need a key
        BETFNPurchaseComponentLine.SetRange("Production BOM No.", Rec."No.");
        //BETFNPurchaseComponentLine.SetRange("Production BOM Line No.");
        BETFNPurchaseComponentLine.SetRange("Production BOM Version Code", Rec."Version Nos.");
        if not BETFNPurchaseComponentLine.IsEmpty() then
            Message(LinesExistsMsg);
    end;

    procedure ValidateModelNo_FN(var ProductionBOMHeader: Record "Production BOM Header")
    var
        Item_LT: Record Item;
        ProdBOMLine_LT: Record "Production BOM Line";
        LineAlreadyExistsErr: Label 'Lines already exist, delete them before.';
    begin
        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetRange("Production BOM No.", ProductionBOMHeader."No.");
        if not ProdBOMLine_LT.IsEmpty() then
            Error(LineAlreadyExistsErr);

        Item_LT.Get(ProductionBOMHeader."BET FN Model No");
        ProductionBOMHeader.Description := Item_LT.Description;
        ProductionBOMHeader."Search Name" := Item_LT."Search Description";
        ProductionBOMHeader."Unit of Measure Code" := Item_LT."Base Unit of Measure";
        ProductionBOMHeader."Creation Date" := WorkDate();
        ProductionBOMHeader."BET FN Season" := Item_LT."BET FN Season";
        ProductionBOMHeader."BET FN Vendor No" := Item_LT."Vendor No.";
        ProductionBOMHeader."BET FN Model No 2" := Item_LT."No. 2";
    end;

    procedure LookupModelNo2_FN(var ProductionBOMHeader: Record "Production BOM Header")
    var
        Item_LT: Record Item;
    begin
        if ProductionBOMHeader."BET FN Model No" <> '' then
            Item_LT.Get(ProductionBOMHeader."BET FN Model No");
        if Page.RunModal(Page::"BET FN Model List", Item_LT) = Action::LookupOK then
            ProductionBOMHeader.Validate("BET FN Model No 2", Item_LT."No. 2");
    end;

    procedure ValidateModelNo2_FN(var ProductionBOMHeader: Record "Production BOM Header")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No.2 not unique.';
    begin
        if ProductionBOMHeader."BET FN Model No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ProductionBOMHeader."BET FN Model No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                ProductionBOMHeader.Validate("BET FN Model No", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;

    procedure OnBeforeCheckVariantIfMandatory(ProductionBOMLine: Record "Production BOM Line"; var IsHandled: Boolean)
    begin
        if ProductionBOMLine."BET FN Base BOM" then
            IsHandled := true;
    end;
}
