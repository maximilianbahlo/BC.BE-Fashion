/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232714 "BET FN Picking Proposal Header"
{

    Caption = 'Picking Proposal Header';
    DrillDownPageId = "BET FN Picking Proposal List";
    LookupPageId = "BET FN Picking Proposal List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Picking Proposal Presel" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(6; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Preselection created,Allocated,Finished';
            OptionMembers = Open,"Preselection created",Allocated,Finished;
            ToolTip = 'Specifies the Status.';
        }
        field(7; "Whse. Shipments"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Header" where("BET FN Allocation Document No" = field("No.")));
            Caption = 'Whse. Shipments';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Warehouse Shipments.';
        }
        field(8; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
        }
        field(9; "Source Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Source Quantity" where("Document No." = field("No.")));
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
            ToolTip = 'Specifies the Source Quantity.';
        }
        field(10; "Outst. Qty. in Whse. Shipment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Outst. Qty. in Whse. Shipment" where("Document No." = field("No.")));
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Outstanding Qty. in Warehouse Shipments.';
        }
        field(11; "Qty. not allocated"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Picking Proposal Line"."Qty. not allocated" where("Document No." = field("No.")));
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity that is not allocated.';
        }
        field(12; "Show all"; Boolean)
        {
            Caption = 'Show all';
            InitValue = true;
        }
        field(15; "Pick. Prop. Template Code"; Code[10])
        {
            Caption = 'Pick. Prop. Template Code';
            TableRelation = "BET FN Picking Prpsl Bat Setup";
            ToolTip = 'Specifies the Picking Proposal Template Code.';
        }
        field(16; "Created From Batch"; Boolean)
        {

            Caption = 'Created From Batch';
            Editable = false;
            ToolTip = 'Specifies if the Document has been created from a batch process.';
        }
        field(21; "Item Filter"; Text[250])
        {
            Caption = 'Item Filter';
            TableRelation = Item;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(23; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(40; "Selected Filter"; Text[250])
        {
            Caption = 'Selected Filter';
            ToolTip = 'Specifies the Selected Filter.';
        }
        field(50; "Allocation sequence"; Enum "BET FN Allocation Sequence")
        {
            Caption = 'Allocation sequence';
            ToolTip = 'Specifies the sequence and prioritization of the documents to allocate.';
            trigger OnValidate()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                AllocationStartedErr: Label 'Modification not allowed, allocation started.';
                WHSShipmentsCreatedErr: Label 'Modification not allowed, whs. shipments created.';
                WrongStatusErr: Label 'Wrong Status.';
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
                        // "Allocation sequence"::"Customer+Order     Sort: Max. Shipment Amount" :
                        //   PickingProposalMgt_LC.CreatePreselectionCustOrder(Rec);
                        // "Allocation sequence"::"Order     Sort:Priority/Order Date" :
                        //   PickingProposalMgt_LC.CreatePreselectionOrder(Rec);
                        "Allocation sequence"::"Customer and Order sorted by Max Shipment Amount":
                            PickingProposalMgt_LC.CreatePreselectionCustOrder(Rec);
                        "Allocation sequence"::"Order sorted by Priority and Order Date":
                            PickingProposalMgt_LC.CreatePreselectionOrder(Rec);
                    end;
                end;
            end;
        }
        field(55; "Split by Shipment Date"; Boolean)
        {
            Caption = 'Split by Shipment Date';
            ToolTip = 'Specifies whether sales order lines with different shipment dates are shown as separate picking proposal lines.';
            trigger OnValidate()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PreselectionExistsErr: Label 'The setting cannot be changed after preselection has been created.';
                WrongStatusErr: Label 'The setting can only be changed while the picking proposal is open.';
            begin
                if Status <> Status::Open then
                    Error(WrongStatusErr);

                PickingProposalPreselection_LT.SetRange("Document No.", "No.");
                if not PickingProposalPreselection_LT.IsEmpty() then
                    Error(PreselectionExistsErr);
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
            ToolTip = 'Specifies the number of fixed warehouse shipment dates.';
        }
        field(70; "Whs. Shipments for User"; Code[50])
        {
            Caption = 'Whs. Shipments for User';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the user.';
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
            ToolTip = 'Specifies the Allocable Amount (LCY).';
        }
        field(90; "Allocable Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No.")));
            Caption = 'Allocable Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Allocable Quantity.';
        }
        field(100; "Not Allocable Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Amount (LCY) not allocated" where("Document No." = field("No.")));
            Caption = 'Not Allocable Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Not Allocable Amount (LCY).';
        }
        field(110; "Not Allocable Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Qty. not allocated" where("Document No." = field("No.")));
            Caption = 'Not Allocable Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Not Allocable Quantity.';
        }
        field(120; "Max. Outst. Amount Filter"; Decimal)
        {
            Caption = 'Max. Ship. Amount Filter';
            ToolTip = 'Specifies the filter for the maximum outstanding amount.';
        }
        field(130; "Whs.Ship.Created Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line"."Amount (LCY)" where("Document No." = field("No."),
                                                                            "To Delete" = const(true)));
            Caption = 'Whs. Ship. Created Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Whs.Ship.Created Amount (LCY).';
        }
        field(140; "Whs.Ship.Created Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No."),
                                                                      "To Delete" = const(true)));
            Caption = 'Whs. Ship. Created Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Whs.Ship.Created Quantity.';
        }
        field(150; "Shipment Method Filter"; Code[10])
        {
            Caption = 'Shipment Method Filter';
            TableRelation = "Shipment Method";
        }
        field(160; "Item Category Filter"; Code[50])
        {
            Caption = 'Item Category Filter';
            TableRelation = "Item Category";
        }
        field(170; "Only Pick Selected Items"; Boolean)
        {
            Caption = 'Only Pick Selected Items';
        }
        field(180; "Customer No. Filter"; Code[50])
        {
            Caption = 'Customer No. Filter';
            TableRelation = Customer;
        }
        field(190; "Ship-to Code Filter"; Code[20])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No. Filter"));
        }
        field(200; "Country Filter"; Code[50])
        {
            Caption = 'Country Filter';
            TableRelation = "Country/Region";
        }
        field(210; "Currency Filter"; Code[20])
        {
            Caption = 'Currency Filter';
            TableRelation = Currency;
        }
        field(220; "Sales Order No. Filter"; Code[50])
        {
            Caption = 'Sales Order No. Filter';
            TableRelation = "Sales Header";
        }
        field(221; "Threshold Value"; Decimal)
        {
            Caption = 'Threshold Value';
            ToolTip = 'Specifies the Threshold Value.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            var
                PickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
            begin
                if "Threshold Value" = 0 then
                    "Use Threshold Value" := false;
                PickingProposalMgt.UpdateDeliveryAccuracyPerHeader(Rec);
            end;
        }
        field(222; "Qty. Allocate 100%"; Decimal)
        {
            Caption = 'Qty. Allocate 100%';
            ToolTip = 'Specifies the Quantity to Allocate 100%.';
            Editable = false;
            FieldClass = FlowField;
            DecimalPlaces = 0 : 2;
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No."), "Delivery Accuracy Item/Colour" = const(100)));
        }
        field(223; "Qty. Allocate Threshold Value"; Decimal)
        {
            Caption = 'Qty. Allocate Threshold Value';
            ToolTip = 'Specifies the Quantity to Allocate at the Threshold Value.';
            Editable = false;
            FieldClass = FlowField;
            DecimalPlaces = 0 : 2;
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("No."), "Delivery Accuracy Item/Colour" = field("Threshold Value Filter")));
        }
        field(224; "Threshold Value Filter"; Decimal)
        {
            Caption = 'Threshold Value Filter';
            ToolTip = 'Specifies the Threshold Value Filter.';
            MinValue = 0;
            MaxValue = 100;
            FieldClass = FlowFilter;
        }
        field(225; "Use Threshold Value"; Boolean)
        {
            Caption = 'Use Threshold Value';
            ToolTip = 'Specifies whether to use the threshold value for filtering picking proposal lines. When enabled, only lines with a delivery accuracy equal to or greater than the threshold value will be considered for allocation.';
            trigger OnValidate()
            var
                ThresholdValueRequiredErr: Label 'Threshold Value must be filled when Use Threshold Value is enabled.';
            begin
                if "Use Threshold Value" and ("Threshold Value" = 0) then
                    Error(ThresholdValueRequiredErr);
            end;
        }
        field(226; "No. of Orders Fully Allocated"; Integer)
        {
            Caption = 'No. of Orders Fully Allocated';
            ToolTip = 'Specifies the number of sales orders in this picking proposal whose outstanding quantity is completely allocated.';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
            CalcFormula = count("BET FN Picking Proposal Presel" where("Document No." = field("No."),
                "Line Type" = const("Sales Order"),
                Allocated = const(true),
                "Allocable Quantity" = filter(> 0),
                "Not Allocable Quantity" = const(0)));
        }
        field(227; "No. of Orders Partly Allocated"; Integer)
        {
            Caption = 'No. of Orders Partially Allocated';
            ToolTip = 'Specifies the number of sales orders in this picking proposal whose outstanding quantity is only partially allocated.';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
            CalcFormula = count("BET FN Picking Proposal Presel" where("Document No." = field("No."),
                "Line Type" = const("Sales Order"),
                Allocated = const(true),
                "Allocable Quantity" = filter(> 0),
                "Not Allocable Quantity" = filter(> 0)));
        }
        field(228; "No. of Orders Not Allocated"; Integer)
        {
            Caption = 'No. of Orders Not Allocated';
            ToolTip = 'Specifies the number of sales orders in this picking proposal for which the allocation proposal was run but no quantity could be allocated.';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
            CalcFormula = count("BET FN Picking Proposal Presel" where("Document No." = field("No."),
                "Line Type" = const("Sales Order"),
                Allocated = const(true),
                "Allocable Quantity" = const(0)));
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Allocations" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Allocations"));
            if NoSeries.AreRelated(FashionSetup_LT.Allocations, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT.Allocations;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    procedure AssistEdit(OldPickingProposalHeader_PT: Record "BET FN Picking Proposal Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Allocations" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Allocations"));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT.Allocations,
           OldPickingProposalHeader_PT."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;
}

