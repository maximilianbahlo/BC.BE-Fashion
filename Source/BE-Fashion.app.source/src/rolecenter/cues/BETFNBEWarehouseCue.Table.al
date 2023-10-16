/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232651 "BET FN BE Warehouse Cue"
{
    Caption = 'BE-Warehouse Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(20; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(21; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(100; "Purchase Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Purchase Header" WHERE(Status = FILTER(>= Released),
                                                         "Expected Receipt Date" = FIELD("Date Filter"),
                                                         "Location Code" = FIELD("Location Filter")));
            Caption = 'Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; Advices; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Advice Header" WHERE("Expected Receipt Date" = FIELD("Date Filter"),
                                                       "Location Code" = FIELD("Location Filter")));
            Caption = 'Advices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Whse. Receipt Documents"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Receipt Header" WHERE("BET FN Expected Receipt Date" = FIELD("Date Filter"),
                                                                  "Location Code" = FIELD("Location Filter")));
            Caption = 'Whse. Receipt Documents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Sales Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Sales Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                      "Location Code" = FIELD("Location Filter")));
            Caption = 'Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "Whse. Shipments Documents"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                                   "Location Code" = FIELD("Location Filter")));
            Caption = 'Whse. Shipments Documents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "From Transfer Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Transfer Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                         "Transfer-from Code" = FIELD("Location Filter")));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(121; "To Transfer Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Transfer Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                         "Transfer-to Code" = FIELD("Location Filter")));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(122; "Whse. Activities"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = FILTER(Movement),
                                                                   "Location Code" = FIELD("Location Filter")));
            Caption = 'Whse. Activities';
            Editable = false;
            FieldClass = FlowField;
        }
        field(123; "No. of Open Stacking Whs. Mov."; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Movement),
                                                                   "BET FN Process Type" = CONST(Stacking),
                                                                   "BET FN Warehouse Status" = CONST(Open)));
            Caption = 'No. of Open Stacking Whs. Movements';
            Editable = false;
            FieldClass = FlowField;
        }
        field(124; "No. of Rel. Stacking Whs. Mov."; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Movement),
                                                                   "BET FN Process Type" = CONST(Stacking),
                                                                   "BET FN Warehouse Status" = CONST("Released for Stacking")));
            Caption = 'No. of Released Stacking Whs. Movements';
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

    // procedure SetRespCenterFilter()
    // var
    //     UserSetupMgt: Codeunit "User Setup Management";
    //     RespCenterCode: Code[10];
    // begin
    //aktuell nicht verwendet
    /*
    RespCenterCode := UserSetupMgt.GetPurchasesFilter;
    if RespCenterCode <> '' then begin
      FilterGroup(2);
      SetRange("Responsibility Center Filter",RespCenterCode);
      FilterGroup(0);
    end;
    */

    // end;
}

