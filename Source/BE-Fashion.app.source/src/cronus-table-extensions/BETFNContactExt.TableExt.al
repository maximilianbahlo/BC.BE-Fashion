/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407849 "BET FN Contact Ext" extends Contact
{
    // Fashion Keys:  Name,First Name,City,Post Code,Address  => Contact Selection
    //                Country/Region Code  => Contact Selection
    //                First Name  => Contact Selection
    //                Customer No.  => Contact Selection
    // 
    // beterna USC 12.07.18 Upgrade NAV 2018 CU05 - Anpassung notwendig
    // beterna CLI 05.08.19 Code-Isolierung: FN-Funktion SetNoMessage_FN gelöscht --> Funktionalität bereits durch Fkt. SetHideValidationDialog vorhanden

    // Alte FN Keys:
    // key(Key13; Name, "First Name", City, "Post Code", Address)
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key14; "Country/Region Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key15; "First Name")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key16; "Customer No.")
    // {
    //     MaintainSIFTIndex = false;
    // }

    fields
    {
        field(5079203; "BET FN Salesperson"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson';
            Description = 'FN CRM';
        }
        field(5079204; "BET FN Customer Number"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            Description = 'FN CRM';
            TableRelation = Customer;
        }
        field(5079205; "BET FN Turnover As Customer"; Decimal)
        {

            CalcFormula = Sum("Value Entry"."BET FN Realized Gs Sales Amt" WHERE("Source Type" = CONST(Customer),
                                                                                 "Source No." = FIELD("BET FN Customer Number"),
                                                                                 "Posting Date" = FIELD("Date Filter")));
            Caption = 'Turnover as Customer';
            Description = 'FN CRM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; "BET FN Regular Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Regular Branch';
            Description = 'FN CRM';
            TableRelation = Location;
        }
        field(5079210; "BET FN Retail Actions"; Integer)
        {

            CalcFormula = Count("Segment Line" WHERE("Contact No." = FIELD("No.")));
            Caption = 'Retail Actions';
            Description = 'FN CRM';
            Editable = false;
            FieldClass = FlowField;
        }
    }

}
