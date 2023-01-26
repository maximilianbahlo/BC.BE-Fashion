/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079374 "BET FN NOS Proposal"
{

    Caption = 'NOS Proposal';
    PageType = Document;
    SourceTable = "BET FN NOS Proposal Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300009)
                {
                    ShowCaption = false;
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
                    field("Start Date"; Rec."Start Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Start Date.';
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ending Date.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Price Group"; Rec."Price Group")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer Price Group.';
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Nos. of Item/Colours"; Rec."Nos. of Item/Colours")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Nos. of Item/Colours.';
                    }
                    field("Total Qantitiy"; Rec."Total Qantitiy")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Qantitiy.';
                    }
                    field("Unit Cost Amount"; Rec."Unit Cost Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit Cost Amount.';
                    }
                }
            }
            part(Zeilen; "BET FN NOS Proposal Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Get Items")
                {
                    ApplicationArea = All;
                    Caption = '&Get Items';
                    Tooltip = '&Get Items';
                    Image = EditLines;
                    RunObject = Report "BET FN NOS Proposal Fillment";
                    RunPageOnRec = true;

                    trigger OnAction()
                    begin
                        Numbering(false);

                        CurrPage.Update();
                    end;
                }
                action("Create NOS Proposal Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Create NOS Proposal Lines';
                    Tooltip = 'Create NOS Proposal Lines';
                    Image = CalculateLines;

                    trigger OnAction()
                    var
                        NOSPropHead_LT: Record "BET FN NOS Proposal Header";
                    begin
                        NOSPropHead_LT.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN NOS Proposal Create", true, false, NOSPropHead_LT);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Get Items_Promoted"; "&Get Items")
                {
                }
                actionref("Create NOS Proposal Lines_Promoted"; "Create NOS Proposal Lines")
                {
                }
            }
        }
    }

    var
        PriceLine_GT: Record "BET FN NOS Proposal Line";
        Cnt_G: Integer;

    procedure Numbering(WithConfirm_P: Boolean)
    var
        RenumberPriceListQst: Label 'Renumber the price list?';
    begin
        if WithConfirm_P then
            if not Confirm(RenumberPriceListQst, false) then
                exit;
        PriceLine_GT.Reset();
        PriceLine_GT.SetRange("Document No.", Rec."No.");
        Cnt_G := 0;
        if PriceLine_GT.Find('-') then
            repeat
                if PriceLine_GT."Line Type" <> PriceLine_GT."Line Type"::Lot then
                    Cnt_G := Cnt_G + 1;
                PriceLine_GT."Pos." := Cnt_G;
                PriceLine_GT.Modify();
            until PriceLine_GT.Next() = 0;
    end;
}

