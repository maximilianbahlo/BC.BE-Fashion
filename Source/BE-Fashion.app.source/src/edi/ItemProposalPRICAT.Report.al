report 5079468 "Item Proposal PRICAT"
{
    // Artikel die dem Kunden in einem Zeitraum geliefert wurden vorschlagen,
    // nur mit Bestand wenn Umlagerungsdebitor
    // Hintergrund: Artikel im Depot des Kunden sollen neue Preise idR. Reduzierung erhalten
    // hier werden die Angebotszeilen erstellt - die Preise zu definieren ist individuell anzupassen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Item Proposal PRICAT';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = SORTING("Item No.", "Posting Date");
            RequestFilterFields = "Posting Date";

            trigger OnAfterGetRecord()
            begin
                Actual_G := Actual_G + 1;
                if (Actual_G mod 50) = 0 then
                    Dialog_G.Update(2, Round(Actual_G / Total_G * 9999, 1));
                if not ItemVariant_GTT.Get("Item No.", "Variant Code") then begin
                    ItemVariant_GTT."Item No." := "Item No.";
                    ItemVariant_GTT.Code := "Variant Code";
                    ItemVariant_GTT.Insert();
                end;
            end;

            trigger OnPostDataItem()
            var
                SalesLine_LT: Record "Sales Line";
                Item_LT: Record Item;
                CreatingLinesLbl: Label '%1 Proposal Lines will be created\@2@@@@@@@@@@@@@', Comment = '%1';
            begin
                Dialog_G.Close();

                // Create Lines
                ItemVariant_GTT.Reset();
                if ItemVariant_GTT.Find('-') then begin
                    Actual_G := 0;
                    Total_G := ItemVariant_GTT.Count();
                    Dialog_G.Open(StrSubstNo(CreatingLinesLbl, TableCaption()));
                    SalesLine_LT.SetRange("Document Type", SalesHeader_GT."Document Type");
                    SalesLine_LT.SetRange("Document No.", SalesHeader_GT."No.");
                    if SalesLine_LT.FindLast() then
                        NextLinoNo_G := SalesLine_LT."Line No." + 10000
                    else
                        NextLinoNo_G := 10000;
                    repeat
                        Actual_G := Actual_G + 1;
                        Dialog_G.Update(2, Round(Actual_G / Total_G * 9999, 1));
                        if not Customer_GT."Transfer Customer" then
                            CreateSalesLine(ItemVariant_GTT)
                        else begin
                            Clear(Item_LT);
                            Item_LT.Get(ItemVariant_GTT."Item No.");
                            Item_LT.SetRange("Location Filter", Customer_GT."Transfer Cust. Location Code");
                            Item_LT.SetRange("Variant Filter", ItemVariant_GTT.Code);
                            Item_LT.CalcFields(Inventory);
                            if Item_LT.Inventory > 0 then
                                CreateSalesLine(ItemVariant_GTT);
                        end;
                    until ItemVariant_GTT.Next() = 0;
                    Dialog_G.Close();
                end;
            end;

            trigger OnPreDataItem()
            var
                TableReadLbl: Label '%1 are read\@2@@@@@@@@@@@@@', Comment = '%1';
            begin
                Dialog_G.Open(StrSubstNo(TableReadLbl, TableCaption()));

                Actual_G := 0;
                Customer_GT.Get(SalesHeader_GT."Sell-to Customer No.");
                if Customer_GT."Transfer Customer" then begin
                    if SetCurrentKey("Location Code", "Entry Type", "Posting Date") then;
                    SetRange("Location Code", Customer_GT."Transfer Cust. Location Code");
                    SetRange("Entry Type", "Entry Type"::Transfer);
                end else begin
                    if SetCurrentKey("Source No.", "Source Type", "Entry Type", "Posting Date") then;
                    SetRange("Source No.", SalesHeader_GT."Sell-to Customer No.");
                    SetRange("Source Type", "Source Type"::Customer);
                    SetRange("Entry Type", "Entry Type"::Sale);
                end;
                ItemVariant_GTT.Reset();
                ItemVariant_GTT.DeleteAll();
                Total_G := Count();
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
        SalesHeader_GT: Record "Sales Header";
        SalesLine_GT: Record "Sales Line";
        Customer_GT: Record Customer;
        ItemVariant_GTT: Record "Item Variant" temporary;
        Dialog_G: Dialog;
        Total_G: Integer;
        Actual_G: Integer;
        NextLinoNo_G: Integer;

    [Scope('OnPrem')]
    procedure SetOfferForItemProposalPRICAT(SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_GT := SalesHeader_PT;
    end;

    [Scope('OnPrem')]
    procedure CreateSalesLine(ItemVariant_PT: Record "Item Variant")
    begin
        SalesLine_GT.Init();
        SalesLine_GT."Document Type" := SalesHeader_GT."Document Type";
        SalesLine_GT."Document No." := SalesHeader_GT."No.";
        SalesLine_GT."Line No." := NextLinoNo_G;
        SalesLine_GT.Insert(true);
        NextLinoNo_G := NextLinoNo_G + 10000;
        SalesLine_GT.Type := SalesLine_GT.Type::Item;
        SalesLine_GT.Validate("No.", ItemVariant_PT."Item No.");
        SalesLine_GT.Validate("Variant Code", ItemVariant_PT.Code);
        SalesLine_GT.Validate(Quantity, 1);
        // EVP einfügen

        SalesLine_GT.Modify();
    end;
}

