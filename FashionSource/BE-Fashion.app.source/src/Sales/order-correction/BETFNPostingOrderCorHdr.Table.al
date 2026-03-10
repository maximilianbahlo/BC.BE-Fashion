/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079308 "BET FN Posting Order Cor Hdr"
{
    Caption = 'Post. Order Correction Header';
    DrillDownPageId = "BET FN Posted Order Cor Lt";
    LookupPageId = "BET FN Posted Order Cor Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Posting Order Cor Ln" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Processing Date"; Date)
        {
            Caption = 'Processing Date';
            ToolTip = 'Specifies the Processing Date.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(7; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason Code.';
        }
        field(8; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
        }
        field(10; Type; Enum "BET FN Order Correction Type")
        {
            Caption = 'Type';
            ToolTip = 'Specifies the Type.';
        }
        field(11; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(12; "From Order No."; Code[20])
        {
            Caption = 'From Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the From Order No.';
        }
        field(13; "To Order No."; Code[20])
        {
            Caption = 'To Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the To Order No.';
        }
        field(15; "Customer Filter"; Code[100])
        {
            Caption = 'Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Customer Filter.';
        }
        field(16; "Shipment Date Filter"; Text[30])
        {
            Caption = 'Shipment Date Filter';
            ToolTip = 'Specifies the Shipment Date Filter.';
        }
        field(19; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
            ToolTip = 'Specifies the New Shipment Date.';
        }
        field(20; "Correction Document No."; Code[20])
        {
            Caption = 'Correction Document No.';
        }
        field(30; "Creation Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Creation Date';
        }
        field(31; "Creation Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Creation Time';
        }
        field(32; "Created by"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created by';
        }
        field(40; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            ToolTip = 'Specifies the Location Filter.';
        }
        field(41; "Agent Filter"; Text[250])
        {
            Caption = 'Agent Filter';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent Filter.';
        }
        field(45; "Process Sales Orders"; Boolean)
        {
            Caption = 'Process Sales Orders';
        }
        field(47; "Cancel Reason Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Cancel Reason".Description where(Code = field("Cancel Reason Code")));
            Caption = 'Cancel Reason Description';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Cancel Reason";
        }
        field(50; "No. of Correction Entries"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Posting Order Cor Ent" where("Posted Corr. Document No." = field("No.")));
            Caption = 'No. of Correction Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "By Substitute Save Price/Disc"; Boolean)
        {
            Caption = 'By Substitute Save Price/Disc';
            ToolTip = 'Specifies the By Substitute Save Price/Disc.';
            trigger OnValidate()
            begin
                TestField(Type, Type::Substitute);
            end;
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

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnDelete()
    var
        PostCorrDocLine_LT: Record "BET FN Posting Order Cor Ln";
    begin
        PostCorrDocLine_LT.SetRange("Document No.", "No.");
        PostCorrDocLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
#pragma warning disable AL0432
        "Creation Date" := WorkDate();
        "Creation Time" := Time();
        "Created by" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;
}

