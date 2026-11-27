/// <summary>
/// [agent]
/// Modules: 
/// </summary>
page 5079239 "BET FN Agent List"
{
    // [commission]

    ApplicationArea = All;
    Caption = 'Agents';
    PageType = List;
    SourceTable = "BET FN Agent";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field("Commission %"; Rec."Commission %")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
                field("No Commission"; Rec."No Commission")
                {
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Sub Agents"; Rec."No. of Sub Agents")
                {
                }
                field("Personal Accounting"; Rec."Personal Accounting")
                {
                }
                field("Accounting Type"; Rec."Accounting Type")
                {
                }
                field("Assigned No."; Rec."Assigned No.")
                {
                }
                field("G/L Account Commission"; Rec."G/L Account Commission")
                {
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
            action("Commission Documents")
            {
                Caption = 'Commission Documents';
                ToolTip = 'Commission Documents';
                Image = Compress;
                RunObject = page "BET FN Commission Calcu Lt";
                RunPageLink = "Agent No." = field(Code);
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
        }
        area(Processing)
        {
            action("Create Commission for marked Agents")
            {
                Caption = 'Create Commission for marked Agents';
                ToolTip = 'Create Commission for marked Agents';
                Image = CreateDocument;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';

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

#pragma warning disable AL0432
                actionref("Create Commission for marked Agents_Promoted"; "Create Commission for marked Agents")
#pragma warning restore AL0432
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
                actionref(SubAgent_Promoted; SubAgent)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        CurrPage.Editable(not CurrPage.LookupMode());

        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// GetSelectionFilter_FN.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter_FN(): Text
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNAgent);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNAgent, BETFNAgent.FieldNo(Code)));
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

