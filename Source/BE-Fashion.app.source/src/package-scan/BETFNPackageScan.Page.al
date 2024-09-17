/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232575 "BET FN Package Scan"
{
    Caption = 'Package Scan';
    PageType = Card;
    SourceTable = "BET FN Package Scan Header";
    InsertAllowed = false;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group("Scan Input")
            {
                Caption = 'Scan Input';

                usercontrol("BET FN ScanField"; "BET ADD ScanField")
                {

                    trigger OnReady()
                    var
                        CaptionLbl: Label 'Input';
                    begin
                        CurrPage."BET FN ScanField".Caption(CaptionLbl);
                        CurrPage."BET FN ScanField".Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                        ScannedNo: Code[20];
                    begin
                        Rec.Modify(true);
                        ScannedNo := CopyStr(Value, 1, 20);

                        BETFNPackageScanMgt.CallInsertFromScanfield(ScannedNo, Rec, Cancel);

                        Cancel := false;
                        CurrPage.Update(false);
                    end;
                }
                field(Cancel; Cancel)
                {
                    Caption = 'Cancel';
                    ToolTip = 'Specifies if the next scanned package will be cancelled.';
                }
            }
            part(Packages; "BET FN Package Scan Sub")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No."), "Document Type" = field("Document Type");
            }
            group("Internal Information")
            {
                Caption = 'Internal Information';
                Visible = not MinimizedView;

                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
                    Editable = false;
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the value of the Created Date field.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the value of the Created Time field.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the value of the Created by user field.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FinishScan)
            {
                Caption = 'Finish Scan';
                Image = Completed;
                ToolTip = 'Finish the scan and process the scanned packages.';
                Visible = not MinimizedView;

                trigger OnAction()
                var
                    BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                begin
                    BETFNPackageScanMgt.FinishPackageScan(Rec, true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(FinishScan_Promoted; FinishScan)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
    begin
        Rec.SetFilter("Location Code", BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(CopyStr(UserId(), 1, 50)));

        CurrPage.Packages.Page.SetVisibility(Rec."Document Type");
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
    begin
        exit(BETFNPackageScanMgt.CloseScanPage(Rec, MinimizedView));
    end;

    var
        Cancel: Boolean;
        MinimizedView: Boolean;

    procedure SetMinimizedView(NewMinimizedView: Boolean)
    begin
        MinimizedView := NewMinimizedView;
    end;
}
