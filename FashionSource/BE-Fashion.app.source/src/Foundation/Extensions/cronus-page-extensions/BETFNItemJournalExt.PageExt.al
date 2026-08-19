/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407709 "BET FN Item Journal Ext" extends "Item Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Reason Code")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Real Gs Sales Pr LCY"; Rec."BET FN Real Gs Sales Pr LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Valuation Price"; Rec."BET FN Valuation Price")
            {
                ApplicationArea = All;
            }
        }

        addafter("Gen. Bus. Posting Group")
        {
            field("BET FN Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Posting Group.';
                Visible = false;
            }
        }

        addafter(Control22)
        {
            field("BET FN Show Scan Fields"; ShowScanFields_G)
            {
                ApplicationArea = All;
                Caption = 'Show Scan Fields';
                ToolTip = 'Specifies whether Scan fields are shown.';
            }
            group("BET FN Item")
            {
                Caption = 'Item';
                Visible = ShowScanFields_G;
                field("BET FN PostingDate"; PostingDate_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Posting Date.';
                    Caption = 'Posting Date';
                }
                field("BET FN DocumentNo"; DocumentNo_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No.';
                    Caption = 'Document No.';
                }
                field("BET FN EntryType"; EntryType_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Entry Type.';
                    Caption = 'Entry Type';
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
                }
                field("BET FN LocationCode"; LocationCode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                    Caption = 'Location Code';
                    TableRelation = Location;
                }
                field("BET FN ScanField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scan Field';

                    trigger OnValidate()
                    var
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                    begin
                        BarcodeScanMgt_LC.HandleBarcodeScan(Barcode_G, Cancel_G, LocationCode_G, PostingDate_G, DocumentNo_G, EntryType_G, Rec, LastScanItemNo_G, LastScanItemDescription_G, LastScanSize_G, LastScanColour_G, LastScanColourText_G, LastEAN_G, QtyScannedLastSKU_G, QtyTotalScanned_G);
                        Clear(Barcode_G);
                        Cancel_G := false;
                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if item is cancelled.';
                    Caption = 'Cancel';
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Clear(ShowScanFields_G);
        Clear(LocationCode_G);
        Clear(PostingDate_G);
        Clear(DocumentNo_G);
        Clear(EntryType_G);
        Clear(LastScanItemNo_G);
        Clear(LastScanItemDescription_G);
        Clear(LastScanSize_G);
        Clear(LastScanColour_G);
        Clear(LastScanColourText_G);
        Clear(LastEAN_G);
        Clear(QtyScannedLastSKU_G);
        Clear(QtyTotalScanned_G);
        Clear(Barcode_G);
    end;

    var
        Cancel_G: Boolean;
        ShowScanFields_G: Boolean;
        LastScanSize_G: Code[10];
        LocationCode_G: Code[10];
        Barcode_G: Code[50];
        DocumentNo_G: Code[20];
        LastEAN_G: Code[50];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        PostingDate_G: Date;
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        EntryType_G: Option;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];
}
