/// <summary>
/// [agent]
/// Modules: 
/// </summary>
page 5079239 "BET FN Agent List"
{
    // [commission]
    // BEDAV SF 22.04.15 Stapel Prov für Vertreter
    // BEDAV CLI 23.09.15 Fkt. GetSelectionFilter_FN
    // BEDAV USC 13.07.16 Anzeige Belegzeilen (Ticket 724)
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Agents';
    PageType = List;
    SourceTable = "BET FN Agent";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Commission % field';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("No Commission"; Rec."No Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "no commission" is active.';
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Only Paid Documents" is active.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Sub Agents"; Rec."No. of Sub Agents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. of Sub Agents.';
                }
                field("Accounting Type"; Rec."Accounting Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Accounting Type field';
                }
                field("Assigned No."; Rec."Assigned No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Assigned No. field';
                }
                field("G/L Account Commission"; Rec."G/L Account Commission")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the G/L Account Commission field';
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
                Tooltip = 'Sub Agents';
                Image = ContactPerson;
                RunObject = Page "BET FN Agents Assigned List";
                RunPageLink = "Main Agent No." = FIELD(Code);
                RunPageMode = View;
            }
            action("Order Commission Lines")
            {
                ApplicationArea = All;
                Caption = 'Order Commission Lines';
                Tooltip = 'Order Commission Lines';
                Image = Documents;
                RunObject = Page "BET FN Document Commission Lns";
                RunPageLink = Type = CONST(Sale),
                              "Document Type" = CONST(Order),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Inv. Commission Lines")
            {
                ApplicationArea = All;
                Caption = 'Posted Inv. Commission Lines';
                Tooltip = 'Posted Inv. Commission Lines';
                Image = Documents;
                RunObject = Page "BET FN Posted Doc Comm Lns";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST(Invoice),
                              "Agent No." = FIELD(Code);
            }
            action("Posted Cr. Memos Commission Lines")
            {
                ApplicationArea = All;
                Caption = 'Posted Cr. Memos Commission Lines';
                Tooltip = 'Posted Cr. Memos Commission Lines';
                Image = Documents;
                RunObject = Page "BET FN Posted Doc Comm Lns";
                RunPageLink = Type = CONST(Sale),
                              "Source Document Type" = CONST("Credit Memo"),
                              "Agent No." = FIELD(Code);
            }
            action("Commission Documents")
            {
                ApplicationArea = All;
                Caption = 'Commission Documents';
                Tooltip = 'Commission Documents';
                Image = Compress;
                RunObject = Page "BET FN Commission Calcu Lt";
                RunPageLink = "Agent No." = FIELD(Code);
            }
        }
        area(processing)
        {
            action("Create Commission for marked Agents")
            {
                ApplicationArea = All;
                Caption = 'Create Commission for marked Agents';
                Tooltip = 'Create Commission for marked Agents';
                Image = CreateDocument;

                trigger OnAction()
                var
                    Agent_LT: Record "BET FN Agent";
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    CurrPage.SetSelectionFilter(Agent_LT);
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CreateCommissionsPerAgent(Agent_LT);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Commission for marked Agents_Promoted"; "Create Commission for marked Agents")
                {
                }
                actionref(SubAgent_Promoted; SubAgent)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());

        // [licensing]
        CheckLicence();
    end;

    procedure GetSelectionFilter_FN(): Text
    var
        Agent: Record "BET FN Agent";
        SelectionFilterManagement: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        //BEDAV CLI 23.09.15 ..
        CurrPage.SetSelectionFilter(Agent);
        exit(SelectionFilterManagement.GetSelectionFilterForAgent_FN(Agent));
        //.. BEDAV CLI 23.09.15
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

