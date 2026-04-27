namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

page 5594146 "Dispo NOS Customer"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Dispo NOS Customer";
    Caption = 'Dispo NOS Customer';
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Key Account for Disposition"; Rec."Key Account for Disposition")
                {
                }
                field("Customer Name"; Rec."Customer Name")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateLinesAction)
            {
                ApplicationArea = All;
                Caption = 'Create Lines';
                ToolTip = 'Creates customer lines for the NOS planning document.';
                Image = CreateDocument;
                Visible = false;

                trigger OnAction()
                begin
                    CreateLines();
                end;
            }
            action(ActivateSelectedLinesAction)
            {
                ApplicationArea = All;
                Caption = 'Activate Selected Lines';
                ToolTip = 'Toggles the active state of the selected customer lines.';
                Image = CheckList;
                Visible = false;

                trigger OnAction()
                begin
                    ActivateSelectedLinesNOS();
                end;
            }
            action(CreateCustomerDetailLinesAction)
            {
                ApplicationArea = All;
                Caption = 'Create Customer Detail Lines';
                ToolTip = 'Creates customer detail lines and recalculates actual values.';
                Image = NewToDo;

                trigger OnAction()
                begin
                    CreateCustomerDetailLinesNOS();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(CreateLinesAction_Promoted; CreateLinesAction)
                {
                }
                actionref(ActivateSelectedLinesAction_Promoted; ActivateSelectedLinesAction)
                {
                }
                actionref(CreateCustomerDetailLinesAction_Promoted; CreateCustomerDetailLinesAction)
                {
                }
            }
        }
    }

    var
        GetActiveCustQst: Label 'Get active customers?';

    local procedure CreateLines()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        if not Confirm(GetActiveCustQst, false) then
            exit;

        DispoNOSHeader.Get(CopyStr(Rec.GetFilter("Document No."), 1, MaxStrLen(DispoNOSHeader."No.")));
        DispoPlanNOSMgt.CreateCustomerLines(DispoNOSHeader);
    end;

    local procedure ActivateSelectedLinesNOS()
    var
        DispoNOSCustomer: Record "Dispo NOS Customer";
    begin
        DispoNOSCustomer.Reset();
        CurrPage.SetSelectionFilter(DispoNOSCustomer);
        if DispoNOSCustomer.FindSet(true) then
            repeat
                DispoNOSCustomer.Active := not DispoNOSCustomer.Active;
                DispoNOSCustomer.Modify();
            until DispoNOSCustomer.Next() = 0;

        CurrPage.Update(false);
    end;

    local procedure CreateCustomerDetailLinesNOS()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        DocumentNo: Code[20];
    begin
        if not Confirm(GetActiveCustQst, false) then
            exit;

        DocumentNo := CopyStr(Rec.GetFilter("Document No."), 1, MaxStrLen(DocumentNo));
        if DocumentNo = '' then
            exit;

        DispoPlanNOSMgt.CreateCustomerDetailLines(DocumentNo, true);
    end;
}
