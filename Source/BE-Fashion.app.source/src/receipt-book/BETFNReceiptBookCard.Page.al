/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079393 "BET FN Receipt Book Card"
{
    // BEDAV FD 17.12.15 Mängelliste + Feldeinblendung Herkunftsbeleg + WE errichten (SM)

    UsageCategory = None;
    Caption = 'Receipt Book Card';
    PageType = Card;
    SourceTable = "BET FN Receipt Book";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer.';
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                    Editable = false;
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Units Of Measure.';
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hang/Lie Goods.';
                }
                field(Costs; Rec.Costs)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costs.';
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field(Time; Time)
                {
                    ApplicationArea = All;
                    Caption = 'Time';
                    Tooltip = 'Specifies the Time.';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Qty.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("<Comment_>"; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("<Package Nos._>"; Rec."Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unction")
            {
                Caption = 'F&unction';
                action("&Wareneingang errichten")
                {
                    ApplicationArea = All;
                    Caption = '&Wareneingang errichten';
                    Tooltip = '&Wareneingang errichten';
                    Image = NewReceipt;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22623 Pending removal - action will be replaced by new action Create Whse. Receipt';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    begin
                        Rec.CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create Whse. Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Create Whse. Receipt';
                    Tooltip = 'Create Whse. Receipt';
                    Image = NewReceipt;

                    trigger OnAction()
                    begin
                        Rec.CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create &Sanction List")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Sanction List';
                    Tooltip = 'Create &Sanction List';
                    Image = NewToDo;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Create Deficiency Lists';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        SanctionMgt_LC: Codeunit "BET FN Sanction Mgt";
                        CreateSanctionsListsQst: Label 'Do you really want to create sanction lists?';
                    begin
                        if Confirm(CreateSanctionsListsQst, true) then
                            SanctionMgt_LC.CreateSanctionFromReceiptBook(Rec);
                    end;
                }
                action("Create &Deficiency List")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Deficiency List';
                    Tooltip = 'Create &Deficiency List';
                    Image = NewToDo;

                    trigger OnAction()
                    var
                        BETFNDeficiencyMgt: Codeunit "BET FN Deficiency Mgt";
                        CreateDeficiencyListsQst: Label 'Do you really want to create deficiency lists?';
                    begin
                        if Confirm(CreateDeficiencyListsQst, true) then
                            BETFNDeficiencyMgt.CreateDeficiencyFromReceiptBook(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            group("&Print")
            {
                Caption = '&Print';
                action("&Receipt Book")
                {
                    ApplicationArea = All;
                    Caption = '&Receipt Book';
                    Tooltip = '&Receipt Book';
                    Image = Print;

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", Rec."Receipt Date");
                        Report.Run(Report::"BET FN Receipt Book", true, false, ReceiptBook_GT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Sanction &Lists")
            {
                ApplicationArea = All;
                Caption = 'Sanction &Lists';
                Tooltip = 'Sanction &Lists';
                Image = CheckList;
                RunObject = Page "BET FN Sanction List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Deficiency Lists';
                ObsoleteTag = '20.2';
            }
            action("Deficiency &Lists")
            {
                ApplicationArea = All;
                Caption = 'Deficiency &Lists';
                Tooltip = 'Deficiency &Lists';
                Image = CheckList;
                RunObject = Page "BET FN Deficiency List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Receipt Book_Promoted"; "&Receipt Book")
                {
                }
                actionref("&Wareneingang errichten_Promoted"; "&Wareneingang errichten")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22623 Pending removal - action will be replaced by new action Create Whse. Receipt';
                    ObsoleteTag = '21.3';
                }
                actionref("Create Whse. Receipt_Promoted"; "Create Whse. Receipt")
                {
                }
                actionref("Create &Sanction List_Promoted"; "Create &Sanction List")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Create Deficiency Lists';
                    ObsoleteTag = '20.2';
                }
                actionref("Create &Deficiency List_Promoted"; "Create &Deficiency List")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(Name);
    end;

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
}

