/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407532 "BET FN Physical Invt D Arch"
{
    // BEDAV OL CZ 04.08.14 aus Demo übernommen
    // BEDAV bg LT 06.02.15 Field 1000
    // BEDAV bg LT 06.02.15 Primkey auf "Entry No." geändert
    // BEDAV SF 29.03.15 Merge
    // BEDAV bg SF 22.04.15 new field 26, Felder Expected Qty., Qty. Actual um Posting Date + Posted Document erweitert.
    // Fashion CLI 07.04.16 Prüfung Lagermitarbeiter
    // BEDAV DAN 28.02.17 Feld Document No. von 10 --> 20 wg. TAB5407531
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert

    Caption = 'Phys. Inventory Date Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            ToolTip = 'Specifies the Location Code.';
        }
        field(2; "Region Code"; Code[10])
        {
            Caption = 'Region Code';
            Editable = false;
            ToolTip = 'Specifies the Region Code.';
        }
        field(4; "Phys. Inventory Date"; Date)
        {
            Caption = 'Phys. Inventory Date';
            NotBlank = true;
            ToolTip = 'Specifies the Phys. Inventory Date.';
        }
        field(5; "Phys. Inventory Date Precision"; Option)
        {
            Caption = 'Phys. Inventory Date Precision';
            OptionCaption = ' ,Morning,Evening';
            OptionMembers = " ",Morning,Evening;
            ToolTip = 'Specifies the Phys. Inventory Date Precision.';
        }
        field(6; "Phys. Inventory Type"; Option)
        {
            Caption = 'Phys. Inventory Type';
            OptionCaption = 'Phys. Inventory,Inventory Adjustment';
            OptionMembers = "Phys. Inventory","Inventory Adjustment";
            ToolTip = 'Specifies the Phys. Inventory Type.';
        }
        field(7; "Phys. Inventory Posted"; Boolean)
        {
            Caption = 'Phys. Inventory Posted';
            Editable = false;
            ToolTip = 'Specifies the Phys. Inventory Posted.';
        }
        field(10; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            Editable = false;
            ToolTip = 'Specifies the Journal Template Name.';
        }
        field(11; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            Editable = false;
            ToolTip = 'Specifies the Journal Batch Name.';
        }
        field(12; "Journal Created"; Boolean)
        {
            Caption = 'Journal Created';
        }
        field(13; "Phys. Inventory Date Confirmed"; Boolean)
        {
            Caption = 'Phys. Inventory Date Confirmed';
        }
        field(14; Brand; Code[10])
        {
            Caption = 'Brand Code';
            ToolTip = 'Specifies the Brand.';
        }
        field(15; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            ToolTip = 'Specifies the Document No.';
        }
        field(16; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
        }
        field(17; "Phys. Inv. File Imported"; Boolean)
        {
            Caption = 'Phys. Inv. File Imported';
        }
        field(19; "In-Transit"; Boolean)
        {
            Caption = 'In-Transit';
            Editable = false;
        }
        field(21; "Document No. Series"; Code[10])
        {
            Caption = 'Document No. Series';
        }
        field(23; "Phys. Inventory Checked"; Boolean)
        {
            Caption = 'Phys. Inventory Checked';
        }
        field(24; "POS Data assigned to Journal"; Boolean)
        {
            Caption = 'POS Data assigned to Journal';
            Editable = false;
        }
        field(26; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
            Description = 'BEDAV SF 22.04.15';
            Editable = false;
            ToolTip = 'Specifies the Posted Document No.';
        }
        field(50; "Purchasing Area Filter"; Code[250])
        {
            Caption = 'Purchasing Area Filter';
        }
        field(51; "Purchasing Group Filter"; Code[250])
        {
            Caption = 'Purchasing Group Filter';
        }
        field(52; "Dispo Area Filter"; Code[250])
        {
            Caption = 'Dispo Area Filter';
        }
        field(53; "Dispo Group Filter"; Code[250])
        {
            Caption = 'Dispo Group Filter';
        }
        field(54; "Item Filter"; Code[250])
        {
            Caption = 'Item Filter';
        }
        field(100; "Expected Qty."; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Phys. Inventory Ledger Entry"."Qty. (Calculated)" where("Location Code" = field("Location Code"),
                                                                                        "Journal Batch Name" = field("Journal Batch Name"),
                                                                                        "BET FN Journal Template Name" = field("Journal Template Name"),
                                                                                        "Posting Date" = field("Phys. Inventory Date")));
            Caption = 'Expected Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Qty.';
        }
        field(101; "Qty. Actual"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Phys. Inventory Ledger Entry"."Qty. (Phys. Inventory)" where("Location Code" = field("Location Code"),
                                                                                             "Journal Batch Name" = field("Journal Batch Name"),
                                                                                             "BET FN Journal Template Name" = field("Journal Template Name"),
                                                                                             "Posting Date" = field("Phys. Inventory Date")));
            Caption = 'Qty. Actual';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity Actual.';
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
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(204; "Last Modification Time"; Time)
        {
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(205; "Last Modification by User"; Code[50])
        {
            Caption = 'Last Modification by User';
            Description = 'beterna USC 06.04.18 Code30 => Code50';
        }
        field(1000; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure FindFirstAllowedRec(Which: Text[1024]): Boolean
    var
        PhysInventoryDateArchive_LT: Record "BET FN Physical Invt D Arch";
        WMSManagement: Codeunit "WMS Management";
    begin
        //BEDAV bg LT 04.03.15 copy from Whse. Shipment HEader
        if Find(Which) then begin
            PhysInventoryDateArchive_LT := Rec;
            while true do begin
                if WMSManagement.LocationIsAllowedToView("Location Code") then
                    exit(true);

                if Next(1) = 0 then begin
                    Rec := PhysInventoryDateArchive_LT;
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
        PhysInventoryDateArchive_LT: Record "BET FN Physical Invt D Arch";
        WMSManagement: Codeunit "WMS Management";
        NextSteps: Integer;
        RealSteps: Integer;
    begin
        //BEDAV bg LT 04.03.15 copy from Whse. Shipment HEader
        RealSteps := 0;
        if Steps <> 0 then begin
            PhysInventoryDateArchive_LT := Rec;
            repeat
                NextSteps := Next(Steps / Abs(Steps));
                if WMSManagement.LocationIsAllowedToView("Location Code") then begin
                    RealSteps := RealSteps + NextSteps;
                    PhysInventoryDateArchive_LT := Rec;
                end;
            until (NextSteps = 0) or (RealSteps = Steps);
            Rec := PhysInventoryDateArchive_LT;
            if not Find() then;
        end;
        exit(RealSteps);
    end;

    procedure ErrorIfUserIsNotWhseEmployee()
    var
        WhseEmployee: Record "Warehouse Employee";
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled_L: Boolean;
        UserIsNotWhseEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        // beterna CLI 21.03.19...
        OnBeforeErrorIfUserIsNotWhseEmployee_FN(WhseEmployee, IsHandled_L);
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled_L);
        if IsHandled_L then
            exit;
        // ...beterna CLI 21.03.19
        if UserId() <> '' then begin
            WhseEmployee.SetRange("User ID", UserId());
            if WhseEmployee.IsEmpty() then
                Error(UserIsNotWhseEmployeeErr, UserId());
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    begin
    end;
}

