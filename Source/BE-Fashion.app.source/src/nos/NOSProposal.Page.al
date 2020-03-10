page 5079374 "NOS Proposal"
{
    Caption = 'NOS Proposal';
    PageType = Document;
    SourceTable = "NOS Proposal Header";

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
                    field("No."; "No.")
                    {

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Start Date"; "Start Date")
                    {
                    }
                    field("Ending Date"; "Ending Date")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Price Group"; "Price Group")
                    {
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Nos. of Item/Colours"; "Nos. of Item/Colours")
                    {
                    }
                    field("Total Qantitiy"; "Total Qantitiy")
                    {
                    }
                    field("Unit Cost Amount"; "Unit Cost Amount")
                    {
                    }
                }
            }
            part(Zeilen; "NOS Proposal Subform")
            {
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
                    Caption = '&Get Items';
                    Image = EditLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Report "NOS Proposal Fillment";
                    RunPageOnRec = true;

                    trigger OnAction()
                    begin
                        Numbering(false);

                        CurrPage.Update();
                    end;
                }
                action("Create NOS Proposal Lines")
                {
                    Caption = 'Create NOS Proposal Lines';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        NOSPropHead_LT: Record "NOS Proposal Header";
                    begin
                        NOSPropHead_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"NOS Proposal Create", true, false, NOSPropHead_LT);
                    end;
                }
            }
        }
    }

    var
        PriceLine_GT: Record "NOS Proposal Line";
        Cnt_G: Integer;

    [Scope('OnPrem')]
    procedure Numbering(WithConfirm_P: Boolean)
    var
    RenumberPriceListQst: Label 'Renumber the price list?';
    begin
        if WithConfirm_P then
            if not Confirm(RenumberPriceListQst, false) then
                exit;
        PriceLine_GT.Reset();
        PriceLine_GT.SetRange("Document No.", "No.");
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

