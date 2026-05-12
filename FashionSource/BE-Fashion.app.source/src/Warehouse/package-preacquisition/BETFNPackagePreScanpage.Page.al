page 5581071 "BET FN Package Pre. Scanpage"
{
    Caption = 'Package Pre. Scanpage';
    PageType = Card;
    SourceTable = "BET FN Package Pre. Scan Buf.";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Package Pre. S. B. Line" = r,
                      tabledata "BET FN Package Preacqu. Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ScanField; ScanField)
                {
                    Caption = 'Scan Field';
                    ToolTip = 'Allows you to enter a EAN to create a new receipt package line.';
                    trigger OnValidate()
                    begin
                        CurrPage.PackagePreScanSubpage.Page.ScanEAN(Rec, TempBETFNPackagePreSBLine, ScanField);
                    end;
                }

                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Editable = false;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    Editable = false;
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    QuickEntry = false;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreScanMgt.GetShippingUnit(Rec);
                    end;
                }
                field(Lenght; Rec.Lenght)
                {
                    QuickEntry = false;
                }
                field(Width; Rec.Width)
                {
                    QuickEntry = false;
                }
                field(Height; Rec.Height)
                {
                    QuickEntry = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    QuickEntry = false;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    QuickEntry = false;
                }
                field("Quantity Factor"; Rec."Quantity Factor")
                {
                    QuickEntry = false;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    QuickEntry = false;
                }
                field(Cancel; Rec.Cancel)
                {
                    QuickEntry = false;
                }
            }

            part(PackagePreScanSubpage; "BET FN Package Pre. Scan Sub.")
            {
                Caption = 'Lines';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreatePackage)
            {
                Caption = 'Create Package';
                ToolTip = 'Creates a warehouse receipt package including the scanned items.';
                Image = PostPrint;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    CurrPage.PackagePreScanSubpage.Page.CreateWhseReceiptPackage(Rec, TempBETFNPackagePreSBLine, BETFNPackagePreacquHeader);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        BETFNPackagePreScanMgt.OpenScanPage(Rec, BETFNPackagePreacquHeader);
    end;

    procedure SetGlobals(BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header")
    begin
        BETFNPackagePreacquHeader := BETFNPackagePreacquHeader2;
    end;

    var
        TempBETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line" temporary;
        BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
        BETFNPackagePreScanMgt: Codeunit "BET FN Package Pre. Scan Mgt.";
        ScanField: Code[20];
}
