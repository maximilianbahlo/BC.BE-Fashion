/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407566 "BET FN WS Order History Header"
{
    // [be-commerce]

    Caption = 'Webshop Order History Header';
    DrillDownPageID = "BET FN WS Order Histories";
    LookupPageID = "BET FN WS Order Histories";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(8; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            NotBlank = true;
            TableRelation = "BET FN WS Channel".Code;
        }
        field(9; "Webshop Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Order No.';
        }
        field(10; "Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(11; "Created at"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Created at';
        }
        field(12; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = ',Cancel,Ship,Return,Credit,Invoice';
            OptionMembers = ,Cancel,Ship,Return,Credit,Invoice;
        }
        field(13; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
        }
        field(14; "Tracking No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking No.';
        }
        field(15; "Package No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Package No.';
            TableRelation = "BET FN Package Header";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Webshop Channel Code", "Sales Order No.")
        {
        }
        key(Key3; "Webshop Channel Code", "Webshop Order No.", "Created at")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
    begin
        TestField("Entry No.", 0);

        WebshopOrderHistoryHeader_LT.Reset();
        WebshopOrderHistoryHeader_LT.LockTable();

        if WebshopOrderHistoryHeader_LT.FindLast() then
            "Entry No." := WebshopOrderHistoryHeader_LT."Entry No." + 1
        else
            "Entry No." := 1;
    end;
}

