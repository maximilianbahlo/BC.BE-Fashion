/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407531 "BET FN Physical Inventory Mgt"
{
    // Fashion CLI 07.04.16 Prüfung Lagermitarbeiter
    //                                       - FN-Code in COD5079433 ausgelagert

    Caption = 'Phys. Inventory Management';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Physical Inventory Mgt";
    DrillDownPageId = "BET FN Physical Inventory Mgt";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Inventory Control" = rd,
                      tabledata "BET FN Physical Inventory Mgt" = r,
                      tabledata "Item Journal Batch" = rd,
                      tabledata "Location" = r,
                      tabledata "User Setup" = r,
                      tabledata "Warehouse Employee" = r;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                TestField("Phys. Inventory Posted", false);
                if Location_LT.Get("Location Code") then
                    if Location_LT."Use As In-Transit" then
                        "In-Transit" := true
                    else
                        "In-Transit" := false;
            end;
        }
        field(3; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Phys. Inventory Date"; Date)
        {
            Caption = 'Phys. Inventory Date';
            NotBlank = true;
            ToolTip = 'Specifies the Physical Inventory Date.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(5; "Phys. Inventory Date Precision"; Option)
        {
            Caption = 'Phys. Inventory Date Precision';
            OptionCaption = ' ,Morning,Evening';
            OptionMembers = " ",Morning,Evening;
            ToolTip = 'Specifies the Phys. Inventory Date Precision.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(6; "Phys. Inventory Type"; Option)
        {
            Caption = 'Phys. Inventory Type';
            OptionCaption = 'Phys. Inventory,Inventory Adjustment';
            OptionMembers = "Phys. Inventory","Inventory Adjustment";
            ToolTip = 'Specifies the Phys. Inventory Type.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(7; "Phys. Inventory Posted"; Boolean)
        {
            Caption = 'Phys. Inventory Posted';
            Editable = false;
            ToolTip = 'Specifies if the Phys. Inventory is Posted.';
        }
        field(9; "Phys. Inventory Expected"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Item Journal Line"."Qty. (Calculated)" where("Location Code" = field("Location Code"),
                                                                             "Journal Template Name" = field("Journal Template Name"),
                                                                             "Journal Batch Name" = field("Journal Batch Name"),
                                                                             "Phys. Inventory" = const(true)));
            Caption = 'Phys. Inventory Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(10; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            Editable = false;
            TableRelation = "Item Journal Template";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(11; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(12; "Journal Created"; Boolean)
        {
            Caption = 'Journal Created';
            Editable = false;
            ToolTip = 'Specifies if the Journal was created.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(13; "Phys. Inventory Date Confirmed"; Boolean)
        {
            Caption = 'Phys. Inventory Date Confirmed';
            ToolTip = 'Specifies if the Phys. Inventory Date is confirmed.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                /*
                if "Phys. Inventory Date Confirmed" AND
                   ("Phys. Inventory Type" = "Phys. Inventory Type"::"Inventory Adjustment")
                then begin
                  TestField("Brand Filter");
                end;
                */

            end;
        }
        field(14; "Brand Filter"; Code[10])
        {
            Caption = 'Brand Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(15; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(16; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(17; "POS Data imported"; Boolean)
        {
            Caption = 'POS Data imported';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(18; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(19; "In-Transit"; Boolean)
        {
            Caption = 'In-Transit';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(20; "Phys. Inventory Actual"; Decimal)
        {

            CalcFormula = sum("Item Journal Line"."Qty. (Phys. Inventory)" where("Location Code" = field("Location Code"),
                                                                                  "Journal Template Name" = field("Journal Template Name"),
                                                                                  "Journal Batch Name" = field("Journal Batch Name"),
                                                                                  "Phys. Inventory" = const(true)));
            Caption = 'Phys. Inventory Actual';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Document No. Series"; Code[20])
        {
            Caption = 'Document No. Series';
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(23; "Phys. Inventory Checked"; Boolean)
        {
            Caption = 'Phys. Inventory Checked';
            ToolTip = 'Specifies if the Phys. Inventory is checked.';
            trigger OnValidate()
            var
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                TestField("Phys. Inventory Posted", false);
                if "Phys. Inventory Checked" then begin
                    TestField("Journal Created", true);
                    if not "POS Data imported" then
                        //TestField("POS Data imported",true);
                        if not ConfirmManagement.GetResponse('Achtung Kassendaten wurden noch nicht importiert. Trotzdem fortsetzen?', false) then
                            Error('Abbruch durch Benutzer');
                end;
            end;
        }
        field(24; "POS Data assigned to Journal"; Boolean)
        {
            Caption = 'POS Data assigned to Journal';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(25; "Qty. In-Transit Calculated"; Boolean)
        {
            Caption = 'Qty. In-Transit Calculated';
        }
        field(26; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
            Editable = false;
        }
        field(50; "Purchasing Area Filter"; Code[250])
        {
            Caption = 'Purchasing Area Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(51; "Purchasing Group Filter"; Code[250])
        {
            Caption = 'Purchasing Group Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(54; "Item Filter"; Code[250])
        {
            Caption = 'Item Filter';

            trigger OnLookup()
            var
                ItemList_LF: Page "Item List";
            begin
                Clear(ItemList_LF);
                ItemList_LF.LookupMode(true);
                if ItemList_LF.RunModal() = Action::LookupOK then
                    Validate("Item Filter", CopyStr(ItemList_LF.GetSelectionFilter(), 1, 250));
            end;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(100; "Posted Qty. Expected"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Phys. Inventory Ledger Entry"."Qty. (Calculated)" where("Location Code" = field("Location Code"),
                                                                                        "Journal Batch Name" = field("Journal Batch Name"),
                                                                                        "BET FN Journal Template Name" = field("Journal Template Name")));
            Caption = 'Posted Qty. Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Posted Qty. Actual"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Phys. Inventory Ledger Entry"."Qty. (Phys. Inventory)" where("Location Code" = field("Location Code"),
                                                                                             "Journal Batch Name" = field("Journal Batch Name"),
                                                                                             "BET FN Journal Template Name" = field("Journal Template Name")));
            Caption = 'Posted Qty. Actual';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Phys. Inventory Loss (Sales)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Phys. Inventory Loss (Sales)';
            Editable = false;
        }
        field(103; "Phys. Inventory Rate (Purch.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Phys. Inventory Rate (Purch.)';
            Editable = false;
        }
        field(104; "Valuation Starting Date"; Date)
        {
            Caption = 'Valuation Starting Date';
            Editable = false;
        }
        field(105; "Valuation Ending Date"; Date)
        {
            Caption = 'Valuation Ending Date';
            Editable = false;
        }
        field(106; "Phys. Inventory Loss (Purch.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Phys. Inventory Loss (Purch.)';
            Editable = false;
        }
        field(107; "Realized Calculation"; Decimal)
        {
            Caption = 'Realized Calculation';
            Editable = false;
        }
        field(108; "Turnover (Cost Amount)"; Decimal)
        {
            Caption = 'Turnover (Cost Amount)';
            Editable = false;
        }
        field(109; "Turnover (Gross Sales Amount)"; Decimal)
        {
            Caption = 'Turnover (Gross Sales Amount)';
            Editable = false;
        }
        field(110; "Deviance Amount (Cost Amount)"; Decimal)
        {
            Caption = 'Deviance Amount (Cost Amount)';
            Editable = false;
        }
        field(111; "Deviance Amount (Gross Sales)"; Decimal)
        {
            Caption = 'Deviance Amount (Gross Sales)';
            Editable = false;
        }
        field(200; "To Post by Scheduler"; Boolean)
        {
            Caption = 'To Post by Scheduler';

            trigger OnValidate()
            var
                UserSetup_LT: Record "User Setup";
                ConfirmManagement: Codeunit "Confirm Management";
                PostBySchedulerQst: Label 'Do you really want to post %1 %2 from %3 with the Scheduler?', Comment = '%1, %2, %3';
            begin
                UserSetup_LT.Get(UserId());
                //!!!UserSetup_GT.TestField("Allow Sched. To Post Phys. Inv",true);

                if "To Post by Scheduler" and
                  ("To Post by Scheduler" <> xRec."To Post by Scheduler")
                then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostBySchedulerQst, "Phys. Inventory Type", "Location Code", "Phys. Inventory Date"), false) then begin
                        "To Post by Scheduler" := false;
                        exit;
                    end;

                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Date Confirmed", true);
                TestField("Journal Created", true);
                if not "In-Transit" then
                    TestField("POS Data imported", true)
                else
                    TestField("Qty. In-Transit Calculated", true);
                TestField("Phys. Inventory Checked", true);
                TestField("Processed by Scheduler", false);
            end;
        }
        field(201; "Processed by Scheduler"; Boolean)
        {
            Caption = 'Processed by Scheduler';
        }
        field(202; "Scheduler Processing Date"; Date)
        {
            Caption = 'Scheduler Processing Date';
            Editable = false;
        }
        field(203; "Last Modification Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(204; "Last Modification Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(205; "Last Modification by User"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Last Modification by User';
        }
        field(5079200; "Not Finish Recording exists"; Boolean)
        {

            CalcFormula = exist("Phys. Invt. Record Header" where("Order No." = field("Document No."),
                                                                   Status = filter(<> Finished)));
            Caption = 'Unfinished Recording exists';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if unfinished recordings are existing.';
        }
    }

    keys
    {
        key(Key1; "Location Code", "Phys. Inventory Date", "Phys. Inventory Date Precision", "Phys. Inventory Type")
        {
            Clustered = true;
        }
        key(Key2; "Journal Template Name", "Journal Batch Name", "Document No.", "Location Code")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnDelete()
    var
        InventoryControl_LT: Record "BET FN Inventory Control";
        ItemJournalBatch_LT: Record "Item Journal Batch";
        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
    begin
        if CurrFieldNo <> 0 then
            TestField("Phys. Inventory Posted", false);

        if ItemJournalBatch_LT.Get("Journal Template Name", "Journal Batch Name") then
            ItemJournalBatch_LT.Delete(true);

        InventoryControl_LT.Reset();
        InventoryControl_LT.SetRange("Location Code", "Location Code");
        InventoryControl_LT.SetRange("Phys. Inventory Date", "Phys. Inventory Date");
        InventoryControl_LT.SetRange("Phys. Inventory Date Precision", "Phys. Inventory Date Precision");
        InventoryControl_LT.SetRange("Phys. Inventory Type", "Phys. Inventory Type");
        InventoryControl_LT.DeleteAll();
        Clear(PhysInventoryMgt_LC);
        PhysInventoryMgt_LC.DeletePhysInvtOrderByInvtMgt(Rec);
    end;

    trigger OnModify()
    begin
#pragma warning disable AL0432
        "Last Modification Date" := WorkDate();
        "Last Modification Time" := Time();
        "Last Modification by User" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    // AlreadySetUpErr: Label '%1 %2 in Lagerort %3 am %4 ist bereits errichtet. Sie können den Termin nur durch Löschung und Neuplanung ändern.', Comment = '%1, %2, %3, %4';
    begin
        Error(RenameNotAllowedErr);

        // TestField("Phys. Inventory Posted", false);
        // if "Journal Created" then
        //     Error(AlreadySetUpErr, Format(xRec."Phys. Inventory Type"), "Journal Batch Name", xRec."Location Code", xRec."Phys. Inventory Date");
    end;

    procedure FindFirstAllowedRec(Which: Text[1024]): Boolean
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        WMSManagement: Codeunit "WMS Management";
    begin
        if Find(Which) then begin
            PhysInventoryManagement_LT := Rec;
            while true do begin
                if WMSManagement.LocationIsAllowedToView("Location Code") then
                    exit(true);

                if Next(1) = 0 then begin
                    Rec := PhysInventoryManagement_LT;
                    if Find(Which) then
                        while true do begin
                            if WMSManagement.LocationIsAllowedToView("Location Code") then
                                exit(true);

                            if Next(-1) = 0 then
                                exit(false);
                        end;
                end;
            end;
        end;
        exit(false);
    end;

    procedure FindNextAllowedRec(Steps: Integer): Integer
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        WMSManagement: Codeunit "WMS Management";
        NextSteps: Integer;
        RealSteps: Integer;
    begin
        RealSteps := 0;
        if Steps <> 0 then begin
            PhysInventoryManagement_LT := Rec;
            repeat
                NextSteps := Next(Steps / Abs(Steps));
                if WMSManagement.LocationIsAllowedToView("Location Code") then begin
                    RealSteps := RealSteps + NextSteps;
                    PhysInventoryManagement_LT := Rec;
                end;
            until (NextSteps = 0) or (RealSteps = Steps);
            Rec := PhysInventoryManagement_LT;
            if not Find() then;
        end;
        exit(RealSteps);
    end;

    [Obsolete('#47557 Pending removal - Deprecated (will be removed on version 30.3)', '27.3')]
    procedure ErrorIfUserIsNotWhseEmployee()
    var
        WhseEmployee: Record "Warehouse Employee";
        IsHandled_L: Boolean;
        YouMustSetupWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
#pragma warning disable AL0432
        OnBeforeErrorIfUserIsNotWhseEmployee_FN(WhseEmployee, IsHandled_L);
#pragma warning restore AL0432
        if IsHandled_L then
            exit;
        if UserId() <> '' then begin
            WhseEmployee.SetRange("User ID", UserId());
            if WhseEmployee.IsEmpty() then
                Error(YouMustSetupWHSEmployeeErr, UserId());
        end;
    end;

    [Obsolete('#47557 Pending removal - Deprecated (will be removed on version 30.3)', '27.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    begin
    end;
}

