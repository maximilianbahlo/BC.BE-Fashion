page 5581072 "BET FN Package Pre. Scan Sub."
{
    Caption = 'Package Pre. Scan Subpage';
    PageType = ListPart;
    SourceTable = "BET FN Package Pre. S. B. Line";
    SourceTableTemporary = true;
    Editable = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("GTIN Code"; Rec."GTIN Code")
                {
                }

                field("Item No."; Rec."Item No.")
                {
                }

                field("Item No. 2"; Rec."Item No. 2")
                {
                }

                field("Variant Code"; Rec."Variant Code")
                {
                }

                field(Colour; Rec.Colour)
                {
                }

                field("Size Run"; Rec."Size Run")
                {
                }

                field(Size; Rec.Size)
                {
                }

                field(Quantity; Rec.Quantity)
                {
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