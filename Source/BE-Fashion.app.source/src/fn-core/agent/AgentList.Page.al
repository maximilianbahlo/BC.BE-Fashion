page 5079239 "Agent List"
{
    // Fashion PROV
    // BEDAV SF 22.04.15 Stapel Prov für Vertreter
    // BEDAV CLI 23.09.15 Fkt. GetSelectionFilter_FN
    // BEDAV USC 13.07.16 Anzeige Belegzeilen (Ticket 724)
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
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
                    ApplicationArea = All;
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                }
                field("No Commission"; "No Commission")
                {
                    ApplicationArea = All;
                }
                field("Only Paid Documents"; "Only Paid Documents")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("No. of Sub Agents"; "No. of Sub Agents")
                {
                    ApplicationArea = All;
                }
                field("Accounting Type"; "Accounting Type")
                {
                    ApplicationArea = All;
                }
                field("Assigned No."; "Assigned No.")
                {
                    ApplicationArea = All;
                }
                field("G/L Account Commission"; "G/L Account Commission")
                {
                    ApplicationArea = All;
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
        area(navigation)
        {
            action(SubAgent)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Order Commission Lines';
                Image = Documents;
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Document Type" = CONST(Order),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Inv. Commission Lines")
            {
                ApplicationArea = All;
                Caption = 'Posted Inv. Commission Lines';
                Image = Documents;
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST(Invoice),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Cr. Memos Commission Lines")
            {
                ApplicationArea = All;
                Caption = 'Posted Cr. Memos Commission Lines';
                Image = Documents;
                RunObject = Page "Posted Doc. Commission Lines";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST("Credit Memo"),
                              "Agent No." = FIELD(Code);
            }
            action("Commission Documents")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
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

