page 5581072 "BET FN Package Pre. Scan Sub."
{
    Caption = 'Package Pre. Scan Subpage';
    PageType = ListPart;
    SourceTable = "BET FN Package Pre. S. B. Line";
    SourceTableTemporary = true;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("EAN Code"; Rec."EAN Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the EAN Code of the scanned item.';
                }

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item no. of the scanned item.';
                }

                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item no. 2 of the scanned item.';
                }

                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the variant code of the scanned item.';
                }

                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the scanned item.';
                }

                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the scanned item.';
                }

                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the scanned item.';
                }

                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how often the item was scanned.';
                }
            }
        }
    }

    procedure ScanEAN(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var ScanField: Code[20])
    var
        BETFNPackagePreScanMgt: Codeunit "BET FN Package Pre. Scan Mgt.";
    begin
        BETFNPackagePreScanMgt.ScanEAN(BETFNPackagePreScanBuf, BETFNPackagePreSBLine, Rec, ScanField);
    end;

    procedure CreateWhseReceiptPackage(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreScanMgt: Codeunit "BET FN Package Pre. Scan Mgt.";
    begin
        BETFNPackagePreScanMgt.CreateReceiptPackageFromScanPage(BETFNPackagePreScanBuf, Rec, BETFNPackagePreSBLine, BETFNPackagePreacquHeader);
    end;
}