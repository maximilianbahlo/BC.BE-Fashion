/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138637 "BET FN Planning Setup"
{

    Caption = 'Planning Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Planning Setup";
    Permissions = tabledata "AllObjWithCaption" = r;

    fields
    {
        field(1; Index; Integer)
        {
            Caption = 'Line no.';
        }
        field(50; "Last Value Entry in FSE"; Integer)
        {
            Caption = 'Last Value Entry in FSE';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(60; "SQL User"; Text[30])
        {
            Caption = 'User for SQL queries';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(61; "SQL PW"; Text[30])
        {
            Caption = 'Password for SQL queries';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(62; "SQL Server"; Text[50])
        {
            Caption = 'EXEC Server';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(63; "SQL Database"; Text[50])
        {
            Caption = 'EXEC Database';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(65; "Last Update FSE"; Date)
        {
            Caption = 'Last Update Statistic Entries';
        }
        field(101; "No. of Records for Warning"; Integer)
        {
            Caption = 'No. of Records for Warning';
            ToolTip = 'Specifies the number of Records for Warning.';
        }
        field(102; "Calc. Start Inventory"; Boolean)
        {
            Caption = 'Calculate Start Inventory';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(103; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series.';
        }
        field(104; "Check For Unsaved Lines"; Boolean)
        {
            Caption = 'Check For Unsaved Lines';
            ToolTip = 'Check for unsaved lines at document release';
        }
        field(105; "No Future Seasons"; Boolean)
        {
            Caption = 'No Future Seasons';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
            ToolTip = 'Specifies the No Future Seasons.';
        }
        field(106; "Assume Reference Values"; Boolean)
        {
            Caption = 'Assume Reference Values';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
            ToolTip = 'Specifies the Assume Reference Values.';
        }
        field(107; "Dateformula Outst. Orders"; DateFormula)
        {
            Caption = 'Dateformula Outst. Orders';
            ToolTip = 'Specifies the Dateformula Outst. Orders.';
        }
        field(108; "Default Dependency Template"; Code[20])
        {
            Caption = 'Default Dependency Template';

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
        }
        field(109; "Show Line Information"; Boolean)
        {
            Caption = 'Show Line Information';
            ToolTip = 'Specifies the Show Line Information.';
        }
        field(110; "Export Table No."; Integer)
        {
            Caption = 'Export Table No.';
            ToolTip = 'Specifies the Export Table No.';
            trigger OnLookup()
            var
                Object_LT: Record AllObjWithCaption;
            begin
                Object_LT.Reset();
                Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
                if Page.RunModal(Page::"Table Objects", Object_LT) = Action::LookupOK then
                    "Export Table No." := Object_LT."Object ID";
            end;

            trigger OnValidate()
            var
                Object_LT: Record AllObjWithCaption;
                IndexTableNotFoundErr: Label 'Index Table not found.';
            begin
                if not Object_LT.Get(Object_LT."Object Type"::Table, "Export Table No.") then
                    Error(IndexTableNotFoundErr);
            end;
        }
        field(111; "Date Field in Export Table"; Integer)
        {
            Caption = 'Date Field in Export Table';
            ToolTip = 'Specifies the Date Field in Export Table.';
            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Date Field in Export Table" := Field_LT."No.";
            end;
        }
        field(112; "PK Field in Export Table"; Integer)
        {
            Caption = 'PK Field in Export Table';
            ToolTip = 'Specifies the PK Field in Export Table.';
            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "PK Field in Export Table" := Field_LT."No.";
            end;
        }
        field(113; "Doc. No. Field in Export Table"; Integer)
        {
            Caption = 'Document No. Field in Export Table';
            ToolTip = 'Specifies the Doc. No. Field in Export Table.';
            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Doc. No. Field in Export Table" := Field_LT."No.";
            end;
        }
        field(114; "Export Season"; Boolean)
        {
            Caption = 'Export Season';
            ToolTip = 'Specifies the Export Season.';
        }
        field(115; "Season Field in Export Table"; Integer)
        {
            Caption = 'Season Field in Export Table';
            ToolTip = 'Specifies the Season Field in Export Table.';
            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Season Field in Export Table" := Field_LT."No.";
            end;
        }
        field(119; "Default Layout Template"; Code[20])
        {
            Caption = 'Default Layout Template';
            TableRelation = "BET FN Planning Layout Tmplt";
            ToolTip = 'Specifies the Default Layout Template.';
        }
        field(120; "Auto Filter On Level Changing"; Boolean)
        {
            Caption = 'Auto Filter On Level Changing';
            ToolTip = 'Specifies the Auto Filter On Level Changing.';
        }
        field(121; "Default Calculation Type"; Option)
        {
            Caption = 'Default Calculation Type';
            OptionCaption = 'Calculation,Margin';
            OptionMembers = Calculation,Margin;

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
            ToolTip = 'Specifies the Default Calculation Type.';
        }
        field(122; "Show Fixed Column"; Boolean)
        {
            Caption = 'Show Fixed Column';
            ToolTip = 'Specifies the Show Fixed Column.';
        }
        field(123; "Auto Create Forecast"; Boolean)
        {
            Caption = 'Auto Create Forecast';
        }
        field(150; "Next Update Fash. Stat. Entr."; Option)
        {
            Caption = 'Next Update Fash. Stat. Entr.';
            OptionCaption = 'None,Partially,Complete';
            OptionMembers = None,Partially,Complete;

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
            ToolTip = 'Specifies the Next Update Fash. Stat. Entr.';
        }
        field(156; "Calculation RIT"; Option)
        {
            Caption = 'Calculation RIT';
            OptionCaption = 'Sale,Purchase,Quantity';
            OptionMembers = Sale,Purchase,Quantity;

            ObsoleteState = Removed;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Removed - field will be removed in future updates';
            ToolTip = 'Specifies the Calculation RIT.';
        }
        field(157; "Use Plan. Dim. Assignments"; Boolean)
        {
            Caption = 'Use Plan. Dim. Assignments';
        }
        field(158; "Create Statistic Entries"; Boolean)
        {
            Caption = 'Create Statistic Entries';
        }
        field(159; "Create Purchase Statistic"; Boolean)
        {
            Caption = 'Create Purchase Statistic';
        }
        field(200; "OTB Level 1"; Code[20])
        {
            Caption = 'OTB Level 1';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the SetupLevel1.';
            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
            begin
                if "OTB Level 1" <> '' then
                    if ("OTB Level 1" = "OTB Level 2") or
                       ("OTB Level 1" = "OTB Level 3") or
                       ("OTB Level 1" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(201; "OTB Level 2"; Code[20])
        {
            Caption = 'OTB Level 2';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the SetupLevel2.';
            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 1" = '' then
                    Error(LevelMustNotBeEmptyErr, 1);

                if "OTB Level 2" <> '' then
                    if ("OTB Level 2" = "OTB Level 1") or
                       ("OTB Level 2" = "OTB Level 3") or
                       ("OTB Level 2" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(202; "OTB Level 3"; Code[20])
        {
            Caption = 'OTB Level 3';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the SetupLevel3.';
            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 2" = '' then
                    Error(LevelMustNotBeEmptyErr, 2);

                if "OTB Level 3" <> '' then
                    if ("OTB Level 3" = "OTB Level 1") or
                       ("OTB Level 3" = "OTB Level 2") or
                       ("OTB Level 3" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(203; "OTB Level 4"; Code[20])
        {
            Caption = 'OTB Level 4';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the SetupLevel4.';
            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 3" = '' then
                    Error(LevelMustNotBeEmptyErr, 3);

                if "OTB Level 4" <> '' then
                    if ("OTB Level 4" = "OTB Level 1") or
                       ("OTB Level 4" = "OTB Level 2") or
                       ("OTB Level 4" = "OTB Level 3") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(301; "Dimension Assignment 1"; Code[20])
        {
            Caption = 'Dimension Assignment 1';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the Dimension Assignment 1.';
        }
        field(302; "Dimension Assignment 2"; Code[20])
        {
            Caption = 'Dimension Assignment 2';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the Dimension Assignment 2.';
        }
        field(303; "Dimension Assignment 3"; Code[20])
        {
            Caption = 'Dimension Assignment 3';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the Dimension Assignment 3.';
        }
        field(304; "Dimension Assignment 4"; Code[20])
        {
            Caption = 'Dimension Assignment 4';
            TableRelation = "BET FN Planning Level";
            ToolTip = 'Specifies the Dimension Assignment 4.';
        }
        field(401; "No. Series Dispo NOS"; Code[20])
        {
            Caption = 'No. Series Dispo NOS';
            ToolTip = 'Specifies the number series for Dispo NOS documents.';
            TableRelation = "No. Series";
        }
        field(402; "Dispo NOS Hist. Val. Edit"; Boolean)
        {
            Caption = 'Dispo NOS Hist. Val. Edit';
            ToolTip = 'Specifies whether historical sales values can be edited for demo purposes.';
        }
        field(403; "Dispo NOS Default Factor"; Decimal)
        {
            Caption = 'Dispo NOS Default Factor';
            ToolTip = 'Specifies the default planning factor for NOS disposition.';
            InitValue = 1;
        }
        field(404; "Dispo NOS Default Order Type"; Code[10])
        {
            Caption = 'Dispo NOS Default Order Type';
            ToolTip = 'Specifies the default order type for NOS purchase orders.';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(405; "Order Season NOS"; Code[10])
        {
            Caption = 'Order Season NOS';
            ToolTip = 'Specifies the order season for NOS purchase orders.';
            TableRelation = "BET FN Season";
        }
        field(406; "NOS Size Key Nos."; Code[20])
        {
            Caption = 'NOS Size Key Nos.';
            ToolTip = 'Specifies the number series for NOS size keys.';
            TableRelation = "No. Series";
        }
        field(407; "NOS Planning Type"; Enum "Dispo NOS Planning Type")
        {
            Caption = 'NOS Planning Type';
            ToolTip = 'Specifies the NOS planning type, either by Item Variant or by Item Colour.';
        }
        field(408; "NOS Period Type"; Enum "Dispo NOS Period Type")
        {
            Caption = 'NOS Period Type';
            ToolTip = 'Specifies the NOS period type, either by Week, Decade or Month.';
        }
        field(409; "NOS Plan Def Periods Before"; Integer)
        {
            Caption = 'NOS Plan Default Periods Before';
            ToolTip = 'Specifies the default number of periods before the current period for new NOS planning documents.';
            InitValue = 6;
            MinValue = 1;
            MaxValue = 34;
        }
        field(410; "NOS Plan Def Periods After"; Integer)
        {
            Caption = 'NOS Plan Default Periods After';
            ToolTip = 'Specifies the default number of periods after the current period for new NOS planning documents.';
            InitValue = 6;
            MinValue = 1;
            MaxValue = 34;
        }
        field(411; "NOS Include Overdue Purch."; Boolean)
        {
            Caption = 'NOS Include Overdue Purchases';
            ToolTip = 'Specifies whether outstanding purchase orders due before the current period are included once in the current period and excluded from past periods using the outstanding quantity basis. Orders without an expected receipt date are excluded.';
        }
        field(412; "NOS Hist. Purch. Qty. Basis"; Enum "Dispo NOS Hist. Purch. Qty.")
        {
            Caption = 'NOS Historical Purchase Quantity Basis';
            ToolTip = 'Specifies whether past periods use outstanding or total quantities on purchase orders by expected receipt date, or posted purchase receipt quantities by posting date. Current and future periods always use outstanding purchase quantities.';
        }
        field(413; "NOS Keep Past Plan Values"; Boolean)
        {
            Caption = 'Keep NOS Plan Values in Past Periods';
            ToolTip = 'Specifies whether planned order quantities and corrections are copied into past periods when NOS documents are recreated, refreshed, or copied from a previous document. If disabled, only current and future periods retain these values.';
        }
        field(414; "NOS Show Item No. 2"; Boolean)
        {
            Caption = 'Show Item No. 2 in NOS Matrix';
            ToolTip = 'Specifies whether the Item No. 2 column is shown in the NOS planning matrix.';
        }
        field(415; "NOS Calculation Periods"; Integer)
        {
            Caption = 'NOS Calculation Periods';
            ToolTip = 'Specifies the default number of completed periods used for NOS calculations, independently of visible columns. The optional current period counts toward the limit of 36 periods.';
            InitValue = 6;
            MinValue = 1;
            MaxValue = 36;

            trigger OnValidate()
            var
                CalculationPeriods: Integer;
            begin
                CalculationPeriods := "NOS Calculation Periods";
                InitializeNOSCalculationParameters();
                "NOS Calculation Periods" := CalculationPeriods;
                TestNOSCalculationPeriodLimit();
            end;
        }
        field(416; "NOS Include Current Period"; Boolean)
        {
            Caption = 'Include Current Period in NOS Calculation';
            ToolTip = 'Specifies whether new NOS documents also include actuals through the work date in the current period, without extrapolation. At most 35 completed periods can then be selected.';

            trigger OnValidate()
            var
                IncludeCurrentPeriod: Boolean;
            begin
                IncludeCurrentPeriod := "NOS Include Current Period";
                InitializeNOSCalculationParameters();
                "NOS Include Current Period" := IncludeCurrentPeriod;
                TestNOSCalculationPeriodLimit();
            end;
        }
        field(417; "NOS Count Zero Periods"; Boolean)
        {
            Caption = 'Count Zero Periods in NOS Calculation';
            ToolTip = 'Specifies whether periods with zero net sales are included in the average for new NOS documents.';
            InitValue = true;

            trigger OnValidate()
            var
                CountZeroPeriods: Boolean;
            begin
                CountZeroPeriods := "NOS Count Zero Periods";
                InitializeNOSCalculationParameters();
                "NOS Count Zero Periods" := CountZeroPeriods;
            end;
        }
        field(418; "NOS Calc. Params. Initialized"; Boolean)
        {
            Caption = 'NOS Calculation Parameters Initialized';
            ToolTip = 'Specifies whether the NOS calculation defaults have been initialized.';
            Editable = false;
        }
        field(419; "NOS Previous Year Mode"; Enum "Dispo NOS Previous Year Mode")
        {
            Caption = 'NOS Previous-Year Mode';
            ToolTip = 'Specifies whether new NOS documents hide previous-year actuals, display them only, or average them with recent average sales. Missing previous-year data leaves the recent average unchanged.';
            InitValue = "Display Only";
        }
        field(420; "NOS Include Transfer Demand"; Boolean)
        {
            Caption = 'NOS Include Transfer Demand';
            ToolTip = 'Specifies whether new NOS documents use net sales and transfers across the selected supplying location group instead of group sales. Only supplying locations may be included in that group.';
        }

    }

    keys
    {
        key(Key1; Index)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        InitializeNOSCalculationParameters();
        TestNOSCalculationPeriodLimit();
    end;

    internal procedure InitializeNOSCalculationParameters(): Boolean
    begin
        if "NOS Calc. Params. Initialized" then
            exit(false);

        "NOS Calculation Periods" := 6;
        "NOS Include Current Period" := false;
        "NOS Count Zero Periods" := true;
        "NOS Calc. Params. Initialized" := true;
        exit(true);
    end;

    local procedure TestNOSCalculationPeriodLimit()
    var
        MaximumPeriods: Integer;
        CalculationPeriodsErr: Label 'Enter between 1 and %1 completed calculation periods. Including the current period must not exceed 36 periods in total.', Comment = '%1 = Maximum number of completed periods';
    begin
        MaximumPeriods := 36;
        if "NOS Include Current Period" then
            MaximumPeriods -= 1;
        if ("NOS Calculation Periods" < 1) or ("NOS Calculation Periods" > MaximumPeriods) then
            Error(CalculationPeriodsErr, MaximumPeriods);
    end;
}

