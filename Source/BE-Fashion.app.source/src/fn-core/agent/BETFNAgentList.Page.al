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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the value of the Commission % field';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                }
                field("No Commission"; Rec."No Commission")
                {
                    ToolTip = 'Specifies if "no commission" is active.';
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                    ToolTip = 'Specifies if "Only Paid Documents" is active.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Sub Agents"; Rec."No. of Sub Agents")
                {
                    ToolTip = 'Specifies the No. of Sub Agents.';
                }
                field("Accounting Type"; Rec."Accounting Type")
                {
                    ToolTip = 'Specifies the value of the Accounting Type field';
                }
                field("Assigned No."; Rec."Assigned No.")
                {
                    ToolTip = 'Specifies the value of the Assigned No. field';
                }
                field("G/L Account Commission"; Rec."G/L Account Commission")
                {
                    ToolTip = 'Specifies the value of the G/L Account Commission field';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            action(SubAgent)
            {
                Caption = 'Sub Agents';
                ToolTip = 'Sub Agents';
                Image = ContactPerson;
                RunObject = page "BET FN Agents Assigned List";
                RunPageLink = "Main Agent No." = field(Code);
                RunPageMode = View;
            }
            action("Order Commission Lines")
            {
                Caption = 'Order Commission Lines';
                ToolTip = 'Order Commission Lines';
                Image = Documents;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Sale),
                              "Document Type" = const(Order),
                              "Agent No." = field(Code);
            }
            action("Posted Inv. Commission Lines")
            {
                Caption = 'Posted Inv. Commission Lines';
                ToolTip = 'Posted Inv. Commission Lines';
                Image = Documents;
                RunObject = page "BET FN Posted Doc Comm Lns";
                RunPageLink = Type = const(Sale),
                              "Source Document Type" = const(Invoice),
                              "Agent No." = field(Code);
            }
            action("Posted Cr. Memos Commission Lines")
            {
                Caption = 'Posted Cr. Memos Commission Lines';
                ToolTip = 'Posted Cr. Memos Commission Lines';
                Image = Documents;
                RunObject = page "BET FN Posted Doc Comm Lns";
                RunPageLink = Type = const(Sale),
                              "Source Document Type" = const("Credit Memo"),
                              "Agent No." = field(Code);
            }
            action("Commission Documents")
            {
                Caption = 'Commission Documents';
                ToolTip = 'Commission Documents';
                Image = Compress;
                RunObject = page "BET FN Commission Calcu Lt";
                RunPageLink = "Agent No." = field(Code);
            }
        }
        area(Processing)
        {
            action("Create Commission for marked Agents")
            {
                Caption = 'Create Commission for marked Agents';
                ToolTip = 'Create Commission for marked Agents';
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

    /// <summary>
    /// GetSelectionFilter_FN.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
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

