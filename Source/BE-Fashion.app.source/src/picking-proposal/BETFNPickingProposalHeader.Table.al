/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232714 "BET FN Picking Proposal Header"
{
    // beterna MTH 26.09.18 Felder 15..16
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'Picking Proposal Header';
    DrillDownPageID = "BET FN Picking Proposal List";
    LookupPageID = "BET FN Picking Proposal List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Editable = false;
        }
        field(4; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
            Editable = false;
        }
        field(6; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Preselection created,Allocated,Finished';
            OptionMembers = Open,"Preselection created",Allocated,Finished;
        }
        field(7; "Whse. Shipments"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Header" where("BET FN Allocation Document No" = field("No.")));
            Caption = 'Whse. Shipments';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(9; "Source Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Source Quantity" where("Document No." = field("No.")));
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(10; "Outst. Qty. in Whse. Shipment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Outst. Qty. in Whse. Shipment" where("Document No." = field("No.")));
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Qty. not allocated"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Qty. not allocated" where("Document No." = field("No.")));
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Show all"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show all';
            InitValue = true;
        }
        field(15; "Pick. Prop. Template Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Pick. Prop. Template Code';
            Description = 'beterna MTH 26.09.18';
            TableRelation = "BET FN Picking Prpsl Bat Setup";
        }
        field(16; "Created From Batch"; Boolean)
        {

            Caption = 'Created From Batch';
            DataClassification = CustomerContent;
            Description = 'beterna MTH 26.09.18';
            Editable = false;
        }
        field(21; "Item Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Filter';
            TableRelation = Item;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(23; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(40; "Selected Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Selected Filter';
        }
        field(50; "Allocation sequence"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation sequence';
            OptionCaption = 'Customer and Order sorted by Max Shipment Amount,Order sorted by Priority and Order Date';
            OptionMembers = "Customer and Order sorted by Max Shipment Amount","Order sorted by Priority and Order Date";

            trigger OnValidate()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                WrongStatusErr: Label 'Wrong Status.';
                AllocationStartedErr: Label 'Modification not allowed, allocation started.';
                WHSShipmentsCreatedErr: Label 'Modification not allowed, whs. shipments created.';
            begin
                if not (Status in [Status::Open, Status::"Preselection created"]) then
                    Error(WrongStatusErr);

                if Status = Status::"Preselection created" then begin
                    PickingProposalPreselection_LT.Reset();
                    PickingProposalPreselection_LT.SetRange("Document No.", "No.");
                    PickingProposalPreselection_LT.SetRange(Allocated, true);
                    if not PickingProposalPreselection_LT.IsEmpty() then
                        Error(AllocationStartedErr);

                    PickingProposalPreselection_LT.SetRange(Allocated);
                    PickingProposalPreselection_LT.SetRange("Whs. Shipment created", true);
                    if not PickingProposalPreselection_LT.IsEmpty() then
                        Error(WHSShipmentsCreatedErr);

                    PickingProposalPreselection_LT.SetRange("Whs. Shipment created");
                    PickingProposalPreselection_LT.DeleteAll();
                    case "Allocation sequence" of
                        // beterna CLI 07.05.2020 #1363...
                        // "Allocation sequence"::"Customer+Order     Sort: Max. Shipment Amount" :
                        //   PickingProposalMgt_LC.CreatePreselectionCustOrder(Rec);
                        // "Allocation sequence"::"Order     Sort:Priority/Order Date" :
                        //   PickingProposalMgt_LC.CreatePreselectionOrder(Rec);
                        "Allocation sequence"::"Customer and Order sorted by Max Shipment Amount":
                            PickingProposalMgt_LC.CreatePreselectionCustOrder(Rec);
                        "Allocation sequence"::"Order sorted by Priority and Order Date":
                            PickingProposalMgt_LC.CreatePreselectionOrder(Rec);
                    // ...beterna CLI 07.05.2020
                    end;
                end;
            end;
        }
        field(60; "No. fixed shipment date"; Integer)
        {

            CalcFormula = count("BET FN Picking Proposal Presel" where("Document No." = field("No."),
                                                                       "Line Type" = const("Sales Order"),
                                                                       "Fixed Shipment Date" = const(true)));
            Caption = 'No. fixed shipment date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Whs. Shipments for User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Whs. Shipments for User';
            TableRelation = User."User Name";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                UserSelection: Codeunit "User Selection";
            begin
                UserSelection.ValidateUserName("Whs. Shipments for User");
            end;
        }
        field(80; "Allocable Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Amount (LCY)" where("Document No." = field("No.")));
            Caption = 'Allocable Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90; "Allocable Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No.")));
            Caption = 'Allocable Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Not Allocable Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Amount (LCY) not allocated" where("Document No." = field("No.")));
            Caption = 'Not Allocable Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Not Allocable Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Qty. not allocated" where("Document No." = field("No.")));
            Caption = 'Not Allocable Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Max. Outst. Amount Filter"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. Ship. Amount Filter';
        }
        field(130; "Whs.Ship.Created Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Amount (LCY)" where("Document No." = field("No."),
                                                                            "To Delete" = const(true)));
            Caption = 'Whs. Ship. Created Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(140; "Whs.Ship.Created Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No."),
                                                                      "To Delete" = const(true)));
            Caption = 'Whs. Ship. Created Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(150; "Shipment Method Filter"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Method Filter';
            TableRelation = "Shipment Method";
        }
        field(160; "Item Category Filter"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Filter';
            TableRelation = "Item Category";
        }
        field(170; "Only Pick Selected Items"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only Pick Selected Items';
        }
        field(180; "Customer No. Filter"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No. Filter';
            TableRelation = Customer;
        }
        field(190; "Ship-to Code Filter"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No. Filter"));
        }
        field(200; "Country Filter"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Country Filter';
            TableRelation = "Country/Region";
        }
        field(210; "Currency Filter"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Filter';
            TableRelation = Currency;
        }
        field(220; "Sales Order No. Filter"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No. Filter';
            TableRelation = "Sales Header";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        PickingProposalMgt_LC.ReopenPickingProposal(Rec, true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        "Creation Date" := WorkDate();
        "Created by User" := UserId();
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField(Allocations);
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT.Allocations, xRec."No. Series", "Creation Date", "No.", "No. Series");
        end;
    end;

    procedure AssistEdit(OldPickingProposalHeader_PT: Record "BET FN Picking Proposal Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField(Allocations);
        if NoSeriesMgt_LC.SelectSeries(FashionSetup_LT.Allocations,
           OldPickingProposalHeader_PT."No. Series", "No. Series") then begin
            NoSeriesMgt_LC.SetSeries("No.");
            exit(true);
        end;
    end;
}

