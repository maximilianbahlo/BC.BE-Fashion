/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
table 5232712 "BET FN Shipping Agent Trkg No"
{
    // beterna bsf 07.11.18 Objekt erstellt

    Caption = 'Shipping Agent Tacking No.';

    fields
    {
        field(1; "Entry No."; Integer)
        {

            AutoIncrement = true;
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(10; "Timestamp Created"; DateTime)
        {

            Caption = 'Timestamp Created';
            DataClassification = CustomerContent;
        }
        field(20; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(30; "Estimated Delivery Date"; Date)
        {

            Caption = 'Estimated Delivery Date';
            DataClassification = CustomerContent;
        }
        field(40; "Tracking-ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking-ID';
        }
        field(50; "Shipping Agent Code"; Code[10])
        {

            Caption = 'Shipping Agent Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Shipping Agent";
        }
        field(60; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(100; Delivered; Boolean)
        {

            Caption = 'Delivered';
            DataClassification = CustomerContent;
        }
        field(1000; "Source Document"; Option)
        {

            Caption = 'Source Document';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer,Outbound Transfer,Prod. Consumption,Prod. Output,Service Order,,,,,,,Assembly Consumption,Assembly Order,,,,,Advice,Package,Pack. Archive,Whse. Shipment,Whse. Receipt,Pst. Whse. Shipment,Pst. Whse. Receipt';
            OptionMembers = " ","Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order","Inbound Transfer","Outbound Transfer","Prod. Consumption","Prod. Output","Service Order",,,,,,,"Assembly Consumption","Assembly Order",,,,,Advice,Package,"Pack. Archive","Whse. Shipment","Whse. Receipt","Pst. Whse. Shipment","Pst. Whse. Receipt";
        }
        field(1010; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            TableRelation = IF ("Source Document" = CONST("Sales Order")) "Sales Header"."No." WHERE("Document Type" = CONST(Order),
                                                                                                    "No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Sales Return Order")) "Sales Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                                                                                                                                                        "No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Purchase Order")) "Purchase Header"."No." WHERE("Document Type" = CONST(Order),
                                                                                                                                                                                                                                                                           "No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Purchase Return Order")) "Purchase Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                                                                                                                                                                                                                                                                                                                                     "No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Inbound Transfer")) "Transfer Header"."No." WHERE("No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Outbound Transfer")) "Transfer Header"."No." WHERE("No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST(Package)) "BET FN Package Header"."No." WHERE("No." = FIELD("Source No."))
            ELSE
            IF ("Source Document" = CONST("Pack. Archive")) "BET FN Package Header Archive"."No." WHERE("No." = FIELD("Source No."));
        }
        field(9010; "Event Code"; Text[20])
        {

            Caption = 'Event Code';
            DataClassification = CustomerContent;
        }
        field(9020; "Shipment Number"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Number';
        }
        field(9040; "Tracking Status"; Text[250])
        {

            Caption = 'Tracking Status';
            DataClassification = CustomerContent;
        }
        field(9041; "Tracking Date"; Date)
        {

            Caption = 'Tracking Date';
            DataClassification = CustomerContent;
        }
        field(9042; "Tracking Time"; Time)
        {

            Caption = 'Tracking Time';
            DataClassification = CustomerContent;
        }
        field(9043; "Tracking City"; Text[100])
        {

            Caption = 'Tracking City';
            DataClassification = CustomerContent;
        }
        field(9044; "Tracking Country"; Text[30])
        {

            Caption = 'Tracking Country';
            DataClassification = CustomerContent;
        }
        field(9045; "Tracking Recipient"; Text[50])
        {

            Caption = 'Tracking Recipient';
            DataClassification = CustomerContent;
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {

            Caption = 'Tracking Recipient Description';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Tracking-ID", "Source No.", "Shipping Agent Code", "Source Document")
        {
        }
    }

    fieldgroups
    {
    }
}

