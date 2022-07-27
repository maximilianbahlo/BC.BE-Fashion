/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232731 "BET FN Sales Area Mgt Cue"
{
    // BEDAV USC 13.07.16 Tabelle angelegt, auf Basis Vorlage aus ENTW_FN_Demo_2016 (Ticket 719)

    Caption = 'Sales Area Managment Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(11; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            Editable = false;
            TableRelation = Location;
            FieldClass = FlowFilter;
        }
        field(20; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(53; "Transfer Orders All"; Integer)
        {
            CalcFormula = Count("Transfer Header");
            Caption = 'Transfer Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Purchase Orders All"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST(Order)));
            Caption = 'Purchase Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Label Print Jobs - All"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header");
            Caption = 'Label Print Jobs - All';
            Description = 'beterna THK 17.04.20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Label Print Jobs Released"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" WHERE(Status = CONST(Released)));
            Caption = 'Label Print Jobs - Released';
            Description = 'beterna THK 17.04.20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Distribution - All"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Distribution Hdr Purch");
            Caption = 'Distribution - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Distribution - Open"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Distribution Hdr Purch" WHERE(Stored = CONST(false)));
            Caption = 'Distribution - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "NOS from Location Inventory"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Replenishment Header" WHERE("Type of Replenishment" = CONST("From Location")));
            Caption = 'NOS from Location Inventory';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "NOS from Order"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Replenishment Header" WHERE("Type of Replenishment" = FILTER(<> "From Location")));
            Caption = 'NOS from Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Price Management - Open"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Price Mgt Header" WHERE(Status = CONST(Open)));
            Caption = 'Price Management - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Price Management - Released"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Price Mgt Header" WHERE(Status = CONST(Released)));
            Caption = 'Price Management - Released';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "Price Management - Posted"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Posted Price Mgt Header");
            Caption = 'Price Management - Posted';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "NOS Items"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count(Item WHERE("BET FN NOS" = CONST(true)));
            Caption = 'NOS Items';
            Editable = false;
            FieldClass = FlowField;
        }
        field(112; "NOS Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Colours Assigned" WHERE(NOS = CONST(true)));
            Caption = 'NOS Item Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(113; "NOS Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count(Location WHERE("BET FN Replenishment From Loc" = FILTER(<> '')));
            Caption = 'NOS Locations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(121; "No. of Loc. Scan not started"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(false)));
            Caption = 'Loc. Scan not started';
            Editable = false;
            FieldClass = FlowField;
        }
        field(122; "No. of Loc. Scan startnot fin"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(false)));
            Caption = 'Loc. Scan started and not finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(123; "No. of Loc. Scan finished"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(true),
                                                                        "Document Finished" = const(false)));
            Caption = 'Loc. Scan finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(124; "Rest. No of L Scan not starte"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(false)));
            Caption = 'Loc. Scan not started';
            Editable = false;
            FieldClass = FlowField;
        }
        field(125; "Rest. No of L Scan start nfin"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(false)));
            Caption = 'Loc. Scan started and not finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(126; "Rest. No of L Scan finished"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(true),
                                                                        "Document finished" = const(false)));
            Caption = 'Loc. Scan finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(127; "Open Pull Back Documents"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Header" where(Status = const(Open)));
            Caption = 'Open Pull Back Documents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(128; "Pull Back Documents To Release"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Header" where(Status = const("SKU per Location calculated")));
            Caption = 'Pull Back Documents To Release';
            Editable = false;
            FieldClass = FlowField;
        }
        field(129; "Open Restackings"; Integer)
        {
            CalcFormula = count("BET FN Restacking Header" where(Status = const(Open)));
            Caption = 'Open Restackings';
            Editable = false;
            FieldClass = FlowField;
        }
        field(130; "Restackings To Release"; Integer)
        {
            CalcFormula = count("BET FN Restacking Header" where(Status = const("Inbound Qty. calc.")));
            Caption = 'Restackings To Release';
            Editable = false;
            FieldClass = FlowField;
        }
        field(131; "Pull Backs in Progress"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Header" where(Status = const(Scan)));
            Caption = 'Pull Backs in Progress';
            Editable = false;
            FieldClass = FlowField;
        }
        field(132; "Restackings in Progress"; Integer)
        {
            CalcFormula = count("BET FN Restacking Header" where(Status = const(Released)));
            Caption = 'Restackings in Progress';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

