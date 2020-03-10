page 5079239 "Agent List"
{
    // Fashion PROV
    // BEDAV SF 22.04.15 Stapel Prov für Vertreter
    // BEDAV CLI 23.09.15 Fkt. GetSelectionFilter_FN
    // BEDAV USC 13.07.16 Anzeige Belegzeilen (Ticket 724)
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    Caption = 'Agent List';
    PageType = List;
    SourceTable = Agent;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field("Commission %"; "Commission %")
                {
                }
                field("Commission Code"; "Commission Code")
                {
                }
                field("No Commission"; "No Commission")
                {
                }
                field("Only Paid Documents"; "Only Paid Documents")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Sub Agents"; "No. of Sub Agents")
                {
                }
                field("Accounting Type"; "Accounting Type")
                {
                }
                field("Assigned No."; "Assigned No.")
                {
                }
                field("G/L Account Commission"; "G/L Account Commission")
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
        area(navigation)
        {
            action(SubAgent)
            {
                Caption = 'Sub Agents';
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Agents Assigned List";
                RunPageLink = "Main Agent No." = FIELD(Code);
                RunPageMode = View;
            }
            action("Order Commission Lines")
            {
                Caption = 'Order Commission Lines';
                Image = Documents;
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Document Type" = CONST(Order),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Inv. Commission Lines")
            {
                Caption = 'Posted Inv. Commission Lines';
                Image = Documents;
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST(Invoice),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Cr. Memos Commission Lines")
            {
                Caption = 'Posted Cr. Memos Commission Lines';
                Image = Documents;
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST("Credit Memo"),
                              "Agent No." = FIELD(Code);
            }
            action("Commission Documents")
            {
                Caption = 'Commission Documents';
                Image = Compress;
                RunObject = Page "Commission Calculation List";
                RunPageLink = "Agent No." = FIELD(Code);
            }
        }
        area(processing)
        {
            action("Create Commission for marked Agents")
            {
                Caption = 'Create Commission for marked Agents';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Agent_LT: Record Agent;
                    CommissionMgt_LC: Codeunit "Commission Mgt.";
                begin
                    CurrPage.SetSelectionFilter(Agent_LT);
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CreateCommissionsPerAgent(Agent_LT);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter_FN(): Text
    var
        Agent: Record Agent;
        SelectionFilterManagement: Codeunit "SelectionFilterManagement Fct.";
    begin
        //BEDAV CLI 23.09.15 ..
        CurrPage.SetSelectionFilter(Agent);
        exit(SelectionFilterManagement.GetSelectionFilterForAgent_FN(Agent));
        //.. BEDAV CLI 23.09.15
    end;
}

