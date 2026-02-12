/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
report 5138646 "BET FN Component Usage"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ComponentUsage.rdlc';
    Caption = 'Component Usage';
    Extensible = true;
    Permissions = tabledata "Item" = r,
                      tabledata "Production BOM Header" = r,
                      tabledata "Production BOM Line" = ri,
                      tabledata "Vendor" = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            column(TempProdBOMLine_GTTmp__No____________Item_GT_Description; TempProdBOMLine_GTT."No." + '  ' + Item_GT.Description)
            {
            }
            column(TempProdBOMLine_GTTmp__Model_No__; TempProdBOMLine_GTT."BET FN Model No")
            {
            }
            column(TempProdBOMLine_GTTmp__Model_Colour_; TempProdBOMLine_GTT."BET FN Model Colour")
            {
            }
            column(TempProdBOMLine_GTTmp__Ingredient_Vendor_No__; TempProdBOMLine_GTT."BET FN Ingredient Vendor No")
            {
            }
            column(VendorName_G; VendorName_G)
            {
            }
            column(ModelCaption; ModelCaptionLbl)
            {
            }
            column(Model_ColourCaption; Model_ColourCaptionLbl)
            {
            }
            column(Vendorno_Caption; Vendorno_CaptionLbl)
            {
            }
            column(Componentusage_for_Caption; Componentusage_for_CaptionLbl)
            {
            }
            column(Vendor_NameCaption; Vendor_NameCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }

            trigger OnAfterGetRecord()
            var
                Vendor_LT: Record Vendor;
            begin
                Vendor_LT.Reset();
                VendorName_G := '';

                if FirstLine_G then begin
                    if TempProdBOMLine_GTT.Find('-') then begin
                        FirstLine_G := false;
                        if Vendor_LT.Get(TempProdBOMLine_GTT."BET FN Ingredient Vendor No") then
                            VendorName_G := Vendor_LT.Name;
                    end;
                end else begin
                    TempProdBOMLine_GTT.Next(1);
                    if Vendor_LT.Get(TempProdBOMLine_GTT."BET FN Ingredient Vendor No") then
                        VendorName_G := Vendor_LT.Name;
                end;
            end;

            trigger OnPreDataItem()
            var
                ComponentNotInBomMsg: Label 'Component not in Prod. BOM.';
            begin
                TempProdBOMLine_GTT.Reset();

                SetRange(Number, 1, TempProdBOMLine_GTT.Count());
                FirstLine_G := true;

                if TempProdBOMLine_GTT.Count() = 0 then
                    Message(ComponentNotInBomMsg);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Item_GT: Record Item;
        TempProdBOMLine_GTT: Record "Production BOM Line" temporary;
        FirstLine_G: Boolean;
        Componentusage_for_CaptionLbl: Label 'Componentusage for:';
        Model_ColourCaptionLbl: Label 'Model Colour';
        ModelCaptionLbl: Label 'Model';
        Vendor_NameCaptionLbl: Label 'Vendor Name';
        Vendorno_CaptionLbl: Label 'Vendorno.';
        VendorName_G: Text[100];

    procedure GetUsage(ComponentnNo_P: Code[20])
    var
        ProdBOMHeader_LT: Record "Production BOM Header";
        ProdBOMLine_LT: Record "Production BOM Line";
        F_L: Dialog;
        Ges_L: Integer;
        I_L: Integer;
    begin
        Item_GT.Get(ComponentnNo_P);

        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetCurrentKey(Type, "No.");
        ProdBOMLine_LT.SetFilter("BET FN Model Variant", '<>%1', '');
        ProdBOMLine_LT.SetFilter("Version Code", '%1', '');
        ProdBOMLine_LT.SetRange("No.", ComponentnNo_P);
        if ProdBOMLine_LT.Find('-') then begin
            F_L.Open('@1@@@@@@@@@@@@@@@@@@@@@@@@@@');
            Ges_L := ProdBOMLine_LT.Count();
            repeat
                I_L := I_L + 1;
                F_L.Update(1, Round(I_L / Ges_L * 10000, 1));

                ProdBOMHeader_LT.Reset();
                ProdBOMHeader_LT.Get(ProdBOMLine_LT."Production BOM No.");

                TempProdBOMLine_GTT.Reset();
                TempProdBOMLine_GTT.SetRange("No.", ProdBOMLine_LT."No.");
                TempProdBOMLine_GTT.SetRange("BET FN Model No", ProdBOMLine_LT."BET FN Model No");
                TempProdBOMLine_GTT.SetRange("BET FN Model Colour", ProdBOMLine_LT."BET FN Model Colour");
                TempProdBOMLine_GTT.SetRange("BET FN Ingredient Vendor No", ProdBOMHeader_LT."BET FN Vendor No");
                if not TempProdBOMLine_GTT.Find('-') then begin
                    TempProdBOMLine_GTT.Init();
                    TempProdBOMLine_GTT."Production BOM No." := ProdBOMLine_LT."Production BOM No.";
                    TempProdBOMLine_GTT."Version Code" := ProdBOMLine_LT."Version Code";
                    TempProdBOMLine_GTT."BET FN Model Variant" := ProdBOMLine_LT."BET FN Model Variant";
                    TempProdBOMLine_GTT."Line No." := ProdBOMLine_LT."Line No.";

                    TempProdBOMLine_GTT."No." := ProdBOMLine_LT."No.";
                    TempProdBOMLine_GTT."BET FN Model No" := ProdBOMLine_LT."BET FN Model No";
                    TempProdBOMLine_GTT."BET FN Model Colour" := ProdBOMLine_LT."BET FN Model Colour";
                    TempProdBOMLine_GTT."BET FN Ingredient Vendor No" := ProdBOMHeader_LT."BET FN Vendor No";
                    TempProdBOMLine_GTT.Insert();
                end;
            until ProdBOMLine_LT.Next() = 0;
            F_L.Close();
        end;
    end;
}

