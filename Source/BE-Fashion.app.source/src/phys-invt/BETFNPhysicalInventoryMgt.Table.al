/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407531 "BET FN Physical Inventory Mgt"
{
    // BEDAV USC 19.03.15  Feld 3 Location Name
    // BEDAV SF 29.03.15 Merge
    // BEDAV SF 22.04.15 new field 26
    // Fashion CLI 07.04.16 Prüfung Lagermitarbeiter
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 16 No. Series, Feld 21 Document No. Series

    Caption = 'Phys. Inventory Management';
    Description = 'FN,INV';

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;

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

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Description = 'USC 19.03.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Phys. Inventory Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Date';
            NotBlank = true;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(5; "Phys. Inventory Date Precision"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Date Precision';
            OptionCaption = ' ,Morning,Evening';
            OptionMembers = " ",Morning,Evening;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(6; "Phys. Inventory Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Type';
            OptionCaption = 'Phys. Inventory,Inventory Adjustment';
            OptionMembers = "Phys. Inventory","Inventory Adjustment";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(7; "Phys. Inventory Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Posted';
            Editable = false;
        }
        field(9; "Phys. Inventory Expected"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Item Journal Line"."Qty. (Calculated)" WHERE("Location Code" = FIELD("Location Code"),
                                                                             "Journal Template Name" = FIELD("Journal Template Name"),
                                                                             "Journal Batch Name" = FIELD("Journal Batch Name"),
                                                                             "Phys. Inventory" = CONST(true)));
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
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(12; "Journal Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Created';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(13; "Phys. Inventory Date Confirmed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Date Confirmed';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                /*
                IF "Phys. Inventory Date Confirmed" AND
                   ("Phys. Inventory Type" = "Phys. Inventory Type"::"Inventory Adjustment")
                then begin
                  TESTFIELD("Brand Filter");
                end;
                */

            end;
        }
        field(14; "Brand Filter"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(15; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = '10 -> 20';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(16; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(17; "POS Data imported"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'POS Data imported';
            Description = 'BEDAV OL CZ 06.08.14 Caption angepasst';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(18; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(19; "In-Transit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In-Transit';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(20; "Phys. Inventory Actual"; Decimal)
        {

            CalcFormula = Sum("Item Journal Line"."Qty. (Phys. Inventory)" WHERE("Location Code" = FIELD("Location Code"),
                                                                                  "Journal Template Name" = FIELD("Journal Template Name"),
                                                                                  "Journal Batch Name" = FIELD("Journal Batch Name"),
                                                                                  "Phys. Inventory" = CONST(true)));
            Caption = 'Phys. Inventory Actual';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Document No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(23; "Phys. Inventory Checked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Checked';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                if "Phys. Inventory Checked" then begin
                    TestField("Journal Created", true);
                    if not "POS Data imported" then
                        //TESTFIELD("POS Data imported",TRUE);
                        if not Confirm('Achtung Kassendaten wurden noch nicht importiert. Trotzdem fortsetzen?', false) then
                            Error('Abbruch durch Benutzer');
                end;
            end;
        }
        field(24; "POS Data assigned to Journal"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'POS Data assigned to Journal';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
            end;
        }
        field(25; "Qty. In-Transit Calculated"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. In-Transit Calculated';
        }
        field(26; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
            Description = 'BEDAV SF 22.04.15';
            Editable = false;
        }
        field(50; "Purchasing Area Filter"; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Area Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(51; "Purchasing Group Filter"; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Group Filter';

            trigger OnValidate()
            begin
                TestField("Phys. Inventory Posted", false);
                TestField("Phys. Inventory Type", "Phys. Inventory Type"::"Inventory Adjustment");
            end;
        }
        field(54; "Item Filter"; Code[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Filter';

            trigger OnLookup()
            var
                ItemList_LF: Page "Item List";
            begin
                Clear(ItemList_LF);
                ItemList_LF.LookupMode(true);
                if ItemList_LF.RunModal() = Action::LookupOK then
                    Validate("Item Filter", ItemList_LF.GetSelectionFilter());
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
            CalcFormula = Sum("Phys. Inventory Ledger Entry"."Qty. (Calculated)" WHERE("Location Code" = FIELD("Location Code"),
                                                                                        "Journal Batch Name" = FIELD("Journal Batch Name"),
                                                                                        "BET FN Journal Template Name" = FIELD("Journal Template Name")));
            Caption = 'Posted Qty. Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Posted Qty. Actual"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Phys. Inventory Ledger Entry"."Qty. (Phys. Inventory)" WHERE("Location Code" = FIELD("Location Code"),
                                                                                             "Journal Batch Name" = FIELD("Journal Batch Name"),
                                                                                             "BET FN Journal Template Name" = FIELD("Journal Template Name")));
            Caption = 'Posted Qty. Actual';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Phys. Inventory Loss (Sales)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Phys. Inventory Loss (Sales)';
            Editable = false;
        }
        field(103; "Phys. Inventory Rate (Purch.)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Phys. Inventory Rate (Purch.)';
            Editable = false;
        }
        field(104; "Valuation Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Starting Date';
            Editable = false;
        }
        field(105; "Valuation Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Ending Date';
            Editable = false;
        }
        field(106; "Phys. Inventory Loss (Purch.)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Phys. Inventory Loss (Purch.)';
            Editable = false;
        }
        field(107; "Realized Calculation"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Calculation';
            Editable = false;
        }
        field(108; "Turnover (Cost Amount)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Turnover (Cost Amount)';
            Editable = false;
        }
        field(109; "Turnover (Gross Sales Amount)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Turnover (Gross Sales Amount)';
            Editable = false;
        }
        field(110; "Deviance Amount (Cost Amount)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Deviance Amount (Cost Amount)';
            Editable = false;
        }
        field(111; "Deviance Amount (Gross Sales)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Deviance Amount (Gross Sales)';
            Editable = false;
        }
        field(200; "To Post by Scheduler"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Post by Scheduler';

            trigger OnValidate()
            var
                UserSetup_LT: Record "User Setup";
                PostBySchedulerQst: Label 'Wollen Sie wirklich %1 %2 vom %3 mit dem Scheduler buchen lassen?', Comment = '%1, %2, %3';
            begin
                UserSetup_LT.Get(UserId());
                //!!!UserSetup_GT.TestField("Allow Sched. To Post Phys. Inv",TRUE);

                if "To Post by Scheduler" and
                  ("To Post by Scheduler" <> xRec."To Post by Scheduler")
                then
                    if not Confirm(StrSubstNo(PostBySchedulerQst, "Phys. Inventory Type", "Location Code", "Phys. Inventory Date"), false) then begin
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
            DataClassification = CustomerContent;
            Caption = 'Processed by Scheduler';
        }
        field(202; "Scheduler Processing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduler Processing Date';
            Editable = false;
        }
        field(203; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(204; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(205; "Last Modification by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification by User';
            Description = 'beterna USC 06.04.18 Code20 => Code50';
        }
        field(5079200; "Not Finish Recording exists"; Boolean)
        {

            CalcFormula = Exist("Phys. Invt. Record Header" WHERE("Order No." = FIELD("Document No."),
                                                                   Status = FILTER(<> Finished)));
            Caption = 'Not Finish Recording exists';
            Description = 'BEDAV bg LT 06.02.15';
            Editable = false;
            FieldClass = FlowField;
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
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ItemJournalBatch_LT: Record "Item Journal Batch";
        InventoryControl_LT: Record "BET FN Inventory Control";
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

        //BEDAV SF 29.03.15 ...
        Clear(PhysInventoryMgt_LC);
        PhysInventoryMgt_LC.DeletePhysInvtOrderByInvtMgt(Rec);
        //... BEDAV SF 29.03.15
    end;

    trigger OnModify()
    begin
        "Last Modification Date" := WorkDate();
        "Last Modification Time" := Time();
        "Last Modification by User" := UserId();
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

    [Scope('OnPrem')]
    procedure FindFirstAllowedRec(Which: Text[1024]): Boolean
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        WMSManagement: Codeunit "WMS Management";
    begin
        //BEDAV bg LT 04.03.15 copy from Whse. Shipment HEader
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

    [Scope('OnPrem')]
    procedure FindNextAllowedRec(Steps: Integer): Integer
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        WMSManagement: Codeunit "WMS Management";
        RealSteps: Integer;
        NextSteps: Integer;
    begin
        //BEDAV bg LT 04.03.15 copy from Whse. Shipment HEader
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

    [Scope('OnPrem')]
    procedure ErrorIfUserIsNotWhseEmployee()
    var
        WhseEmployee: Record "Warehouse Employee";
        IsHandled_L: Boolean;
        YouMustSetupWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        // beterna CLI 21.03.19...
        OnBeforeErrorIfUserIsNotWhseEmployee_FN(WhseEmployee, IsHandled_L);
        if IsHandled_L then
            exit;
        // ...beterna CLI 21.03.19
        if UserId() <> '' then begin
            WhseEmployee.SetRange("User ID", UserId());
            if WhseEmployee.IsEmpty() then
                Error(YouMustSetupWHSEmployeeErr, UserId());
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    begin
    end;
}

