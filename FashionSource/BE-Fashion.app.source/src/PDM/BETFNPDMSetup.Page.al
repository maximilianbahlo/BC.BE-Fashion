/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5138670 "BET FN PDM Setup"
{

    ApplicationArea = All;
    Caption = 'PDM Setup';
    PageType = Card;
    SourceTable = "BET FN PDM Setup";
    UsageCategory = Administration;
    Extensible = true;
    Permissions = tabledata "Process Chain Setup" = rimd;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sample Location"; Rec."Sample Location")
                {
                }
                field("Sample Sales Location"; Rec."Sample Sales Location")
                {
                }
                field("Transfer Location Code"; Rec."Transfer Location Code")
                {
                }
                field("Use Style Card"; Rec."Use Style Card")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Never used in the system';
                    ObsoleteTag = '26.5';

                }
                field("Default Item Procedure"; Rec."Default Item Procedure")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Pending - Not used anymore';
                    ObsoleteTag = '26.5';

                }
                field("Washing Labels Font"; Rec."Washing Labels Font")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field("Show Details Page"; Rec."Show Details Page")
                {
                }
                field("Admeas. Scale Tolerance Factor"; Rec."Admeas. Scale Tolerance Factor")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field(Calculations; Rec.Calculations)
                {
                }
                field("Sample Orders"; Rec."Sample Orders")
                {
                }
                field("Sample Sales Orders"; Rec."Sample Sales Orders")
                {
                }

                field(Collections; Rec.Collections)
                {
                }
                field("Production BOM Template"; Rec."Production BOM Template")
                {
                }
                field(Ingredients; Rec.Ingredients)
                {
                }
                field("Admeasurement Scale Nos."; Rec."Admeasurement Scale Nos.")
                {
                }
                field("Prod. Admeasurement Scale Nos."; Rec."Prod. Admeasurement Scale Nos.")
                {
                }
            }
            group("Process Chain")
            {
                Caption = 'Process Chain';

                field("Show PO Proc. Chain on Item"; ShowPOProcChainOnItem)
                {
                    Caption = 'Show Purchase Order Process Chains on Item';
                    ToolTip = 'Specifies whether process chains from purchase orders should also be displayed on the item card. When enabled, the Item No. field is populated on process chain headers to enable filtering by item.';

                    trigger OnValidate()
                    var
                        BETFNProcessChainSetup: Record "Process Chain Setup";
                    begin
                        SetValuesFromProcessChainSetup(BETFNProcessChainSetup.FieldNo("Show PO Proc. Chain on Item"), ShowPOProcChainOnItem);
                    end;
                }
                field("Auto Apply Template"; AutoApplyTemplate)
                {
                    Caption = 'Automatically Apply Template on Assignment';
                    ToolTip = 'Specifies whether template lines should be automatically applied when a template is assigned to a process chain header. When enabled, the template lines are immediately created without requiring the Get Templates action.';

                    trigger OnValidate()
                    var
                        BETFNProcessChainSetup: Record "Process Chain Setup";
                    begin
                        SetValuesFromProcessChainSetup(BETFNProcessChainSetup.FieldNo("Auto Apply Template"), AutoApplyTemplate);
                    end;
                }
            }
            group(Path)
            {
                Caption = 'Path';
                group(Photos)
                {
                    Caption = 'Photos';
                    field("Photo Path"; Rec."Photo Path")
                    {
                    }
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
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    trigger OnAfterGetCurrRecord()
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
    begin
        ShowPOProcChainOnItem := GetValuesFromProcessChainSetup(BETFNProcessChainSetup.FieldNo("Show PO Proc. Chain on Item"));
        AutoApplyTemplate := GetValuesFromProcessChainSetup(BETFNProcessChainSetup.FieldNo("Auto Apply Template"));
    end;

    var
        ShowPOProcChainOnItem: Boolean;
        AutoApplyTemplate: Boolean;

    procedure SetValuesFromProcessChainSetup(ProcessChainSetupFieldNo: Integer; ValueVariant: Variant)
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not BETFNProcessChainSetup.Get() then begin
            BETFNProcessChainSetup.Init();
            BETFNProcessChainSetup.Insert();
        end;
        RecRef.GetTable(BETFNProcessChainSetup);
        FieldRef := RecRef.Field(ProcessChainSetupFieldNo);
        FieldRef.Value := ValueVariant;
        RecRef.Modify()
    end;

    procedure GetValuesFromProcessChainSetup(ProcessChainSetupFieldNo: Integer): Variant
    var
        ProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not ProcessChainSetup.Get() then
            exit('');
        RecRef.GetTable(ProcessChainSetup);
        FieldRef := RecRef.Field(ProcessChainSetupFieldNo);
        exit(FieldRef.Value);
    end;

    procedure SetShowPOProcChainOnItemForProcessChainSetup(ShowPOProcChain: Boolean)
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not BETFNProcessChainSetup.Get() then begin
            BETFNProcessChainSetup.Init();
            BETFNProcessChainSetup.Insert();
        end;
        RecRef.GetTable(BETFNProcessChainSetup);
        FieldRef := RecRef.Field(20); // Show PO Proc. Chain on Item
        FieldRef.Value := ShowPOProcChain;
        RecRef.SetTable(BETFNProcessChainSetup);
        BETFNProcessChainSetup.Modify();
    end;

    procedure GetShowPOProcChainOnItemForProcessChainSetup(): Boolean
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not BETFNProcessChainSetup.Get() then
            exit(false);
        RecRef.GetTable(BETFNProcessChainSetup);
        FieldRef := RecRef.Field(20); // Show PO Proc. Chain on Item
        exit(FieldRef.Value);
    end;

    [Obsolete('#0815 Pending removal - Procedure Changed', '27.5')]
    procedure SetDocumentNosForProcessChainSetup(DocumentNos: Code[20])
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not BETFNProcessChainSetup.Get() then begin
            BETFNProcessChainSetup.Init();
            BETFNProcessChainSetup.Insert();
        end;
        RecRef.GetTable(BETFNProcessChainSetup);
        FieldRef := RecRef.Field(10); // Process Chain Document Nos
        FieldRef.Value := DocumentNos;
        RecRef.SetTable(BETFNProcessChainSetup);
        BETFNProcessChainSetup.Modify();
    end;

    [Obsolete('#0815 Pending removal - Procedure Changed', '27.5')]
    procedure GetDocumentNosForProcessChainSetup(): Code[20]
    var
        BETFNProcessChainSetup: Record "Process Chain Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if not BETFNProcessChainSetup.Get() then
            exit('');
        RecRef.GetTable(BETFNProcessChainSetup);
        FieldRef := RecRef.Field(10); // Process Chain Document Nos
        exit(FieldRef.Value);
    end;
}