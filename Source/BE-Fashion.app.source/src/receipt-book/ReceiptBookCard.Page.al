page 5079393 "Receipt Book Card"
{
    // BEDAV FD 17.12.15 Mängelliste + Feldeinblendung Herkunftsbeleg + WE errichten (SM)

    Caption = 'Receipt Book Card';
    PageType = Card;
    SourceTable = "Receipt Book";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Receipt Date"; "Receipt Date")
                {
                }
                field("Vendor/Customer"; "Vendor/Customer")
                {
                }
                field("Vendor/Customer No."; "Vendor/Customer No.")
                {
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Units Of Measure"; "Units Of Measure")
                {
                }
                field("Qty. Units Of Measure"; "Qty. Units Of Measure")
                {
                }
                field("Hang/Lie Goods"; "Hang/Lie Goods")
                {
                }
                field(Costs; Costs)
                {
                }
                field("Package Nos."; "Package Nos.")
                {
                }
                field(Comment; Comment)
                {
                }
                field(Time; Time)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Status; Status)
                {
                }
                field("Receipt Qty."; "Receipt Qty.")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("<Comment_>"; Comment)
                {
                }
                field("<Package Nos._>"; "Package Nos.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
                    Caption = '&Wareneingang errichten';
                    Image = NewReceipt;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create &Sanction List")
                {
                    Caption = 'Create &Sanction List';
                    Image = NewToDo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SanctionMgt_LC: Codeunit "Sanction Mgt.";
                        CreateSanctionsListsQst: Label 'Do you really want to create sanction lists?';
                    begin
                        if Confirm(CreateSanctionsListsQst, true) then
                            SanctionMgt_LC.CreateSanctionFromReceiptBook(Rec);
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
                    Caption = '&Receipt Book';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", "Receipt Date");
                        Report.Run(Report::"Receipt Book", true, false, ReceiptBook_GT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Sanction &Lists")
            {
                Caption = 'Sanction &Lists';
                Image = CheckList;
                RunObject = Page "Sanction List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcFields(Name);
    end;

    var
        ReceiptBook_GT: Record "Receipt Book";
}

