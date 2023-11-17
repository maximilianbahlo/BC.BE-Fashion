page 5581071 "BET FN Package Pre. Scanpage"
{
    Caption = 'Package Pre. Scanpage';
    PageType = Card;
    SourceTable = "BET FN Package Pre. Scan Buf.";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ApplicationArea = All;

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
                    ToolTip = 'Specifies the no. of the vendor that sends the packages.';
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the name of the vendor that sends the packages.';
                    Editable = false;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies from which order items should be packaged.';
                    Editable = false;
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    ToolTip = 'Specifies the format of the shipping unit or package.';
                    QuickEntry = false;
                    trigger OnValidate()
                    begin
                        BETFNPackagePreScanMgt.GetShippingUnit(Rec);
                    end;
                }
                field(Lenght; Rec.Lenght)
                {
                    ToolTip = 'Specifies which default length the packages should have in cm.';
                    QuickEntry = false;
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies which default width the packages should have in cm.';
                    QuickEntry = false;
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies which default height the packages should have in cm.';
                    QuickEntry = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies which default net weight the packages should have in kg.';
                    QuickEntry = false;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies which default gross weight the packages should have in kg.';
                    QuickEntry = false;
                }
                field("Quantity Factor"; Rec."Quantity Factor")
                {
                    ToolTip = 'Specifies the quantity used per scan.';
                    QuickEntry = false;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    ToolTip = 'Specifies wheather overship of the package shipment is allowed or not.';
                    QuickEntry = false;
                }
                field(Cancel; Rec.Cancel)
                {
                    ToolTip = 'Specifies whether to reduce the quantity on the next scan of the EAN.';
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
