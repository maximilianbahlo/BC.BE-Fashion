page 5581072 "BET FN Package Pre. Scan Sub."
{
    Caption = 'Package Pre. Scan Subpage';
    PageType = ListPart;
    SourceTable = "BET FN Package Pre. S. B. Line";
    SourceTableTemporary = true;
    Editable = false;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("EAN Code"; Rec."EAN Code")
                {
                    ToolTip = 'Specifies the EAN Code of the scanned item.';
                }

                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the item no. of the scanned item.';
                }

                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the item no. 2 of the scanned item.';
                }

                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant code of the scanned item.';
                }

                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the scanned item.';
                }

                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the size run of the scanned item.';
                }

                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the scanned item.';
                }

                field(Quantity; Rec.Quantity)
                {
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