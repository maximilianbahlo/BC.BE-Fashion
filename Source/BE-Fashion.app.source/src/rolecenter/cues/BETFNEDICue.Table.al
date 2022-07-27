/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5079491 "BET FN EDI Cue"
{
    // beterna USC 07.03.18 - Feld 5407700 EDI Export Cont. To Export Filter ergänzt um Has Error = No

    Caption = 'EDI Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PK; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(3; "Item Journal Template Filter"; Code[10])
        {

            Caption = 'Item Journal Template Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Journal Template";
        }
        field(4; "Journal Batch Filter"; Code[10])
        {

            Caption = 'Journal Batch Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Item Journal Template Filter"));
        }
        field(10; "EDI IN PRICAT"; Integer)
        {

            CalcFormula = Count("BET FN IN PRICAT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN PRICAT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "EDI IN PRICAT Error"; Integer)
        {

            CalcFormula = Count("BET FN IN PRICAT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "EDI IN ORDRSP"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDRSP Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN ORDRSP';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "EDI IN ORDRSP Error"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDRSP Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "EDI IN DESADV"; Integer)
        {

            CalcFormula = Count("BET FN IN DESADV Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN DESADV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "EDI IN DESADV Error"; Integer)
        {

            CalcFormula = Count("BET FN IN DESADV Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "EDI IN INVOIC"; Integer)
        {

            CalcFormula = Count("BET FN IN INVOIC Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN INVOIC';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "EDI IN INVOIC Error"; Integer)
        {

            CalcFormula = Count("BET FN IN INVOIC Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "EDI IN SLSRPT"; Integer)
        {

            CalcFormula = Count("BET FN IN SLSRPT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN SLSRPT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "EDI IN SLSRPT Error"; Integer)
        {

            CalcFormula = Count("BET FN IN SLSRPT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "EDI IN INVRPT"; Integer)
        {

            CalcFormula = Count("BET FN IN INVRPT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN INVRPT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "EDI IN INVRPT Error"; Integer)
        {

            CalcFormula = Count("BET FN IN INVRPT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "EDI IN ORDERS"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDERS Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN ORDERS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "EDI IN ORDERS Error"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDERS Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "EDI IN ORDRSP Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDRSP Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "EDI IN ORDRSP To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDRSP Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "EDI IN DESADV Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN DESADV Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "EDI IN DESADV To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN DESADV Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "EDI IN INVOIC Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN INVOIC Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "EDI IN INVOIC To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN INVOIC Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "EDI IN SLSRPT Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN SLSRPT Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "EDI IN SLSRPT To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN SLSRPT Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "EDI IN INVRPT Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN INVRPT Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "EDI IN INVRPT To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN INVRPT Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(36; "EDI IN ORDERS Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDERS Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "EDI IN ORDERS To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN ORDERS Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "EDI OUT ORDERS"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDERS Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT ORDERS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(41; "EDI OUT ORDERS Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDERS Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(42; "EDI OUT PRICAT"; Integer)
        {

            CalcFormula = Count("BET FN OUT PRICAT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT PRICAT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "EDI OUT PRICAT Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT PRICAT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(44; "EDI OUT SLSRPT"; Integer)
        {

            CalcFormula = Count("BET FN OUT SLSRPT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT SLSRPT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(45; "EDI OUT SLSRPT Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT SLSRPT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "EDI OUT INVRPT"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVRPT Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT INVRPT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(47; "EDI OUT INVRPT Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVRPT Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(48; "EDI OUT ORDRSP"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDRSP Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT ORDRSP';
            Editable = false;
            FieldClass = FlowField;
        }
        field(49; "EDI OUT ORDRSP Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDRSP Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "EDI OUT INVOICE"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVOIC Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT INVOICE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "EDI OUT INVOICE Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVOIC Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT INVOICE Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "EDI OUT DESADV"; Integer)
        {

            CalcFormula = Count("BET FN OUT DESADV Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI OUT DESADV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "EDI OUT DESADV Error"; Integer)
        {

            CalcFormula = Count("BET FN OUT DESADV Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI OUT DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; "EDI OUT ORDERS Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDERS Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT ORDERS Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(55; "EDI OUT ORDERS To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDERS Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(56; "EDI OUT PRICAT Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT PRICAT Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT PRICAT Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(57; "EDI OUT PRICAT To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT PRICAT Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(58; "EDI OUT SLSRPT Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT SLSRPT Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT SLSRPT Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(59; "EDI OUT SLSRPT To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT SLSRPT Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "EDI OUT INVRPT Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVRPT Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT INVRPT Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61; "EDI OUT INVRPT To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVRPT Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "EDI OUT ORDRSP Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDRSP Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT ORDRSP Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "EDI OUT ORDRSP To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT ORDRSP Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; "EDI OUT INVOICE Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVOIC Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT INVOICE Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "EDI OUT INVOICE To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT INVOIC Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT INVOICE Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(66; "EDI OUT DESADV Exported"; Integer)
        {

            CalcFormula = Count("BET FN OUT DESADV Header" WHERE("File created" = CONST(true)));
            Caption = 'EDI OUT DESADV Exported';
            Editable = false;
            FieldClass = FlowField;
        }
        field(67; "EDI OUT DESADV To Export"; Integer)
        {

            CalcFormula = Count("BET FN OUT DESADV Header" WHERE("File created" = CONST(false),
                                                           "Has Error" = CONST(false)));
            Caption = 'EDI OUT DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "EDI IN DESADV Processed Arch."; Integer)
        {

            CalcFormula = Count("BET FN IN DESADV Header Arch" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(71; "EDI IN PRICAT Line Archiv"; Integer)
        {

            CalcFormula = Count("BET FN IN PRICAT Line Archive" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN PRICAT Line Archiv';
            Editable = false;
            FieldClass = FlowField;
        }
        field(72; "EDI IN INVOIC Processed Arch."; Integer)
        {

            CalcFormula = Count("BET FN IN INVOIC Header Arch" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "POS New Journal Lines"; Integer)
        {

            CalcFormula = Count("Item Journal Line" WHERE("Journal Template Name" = FIELD(FILTER("Item Journal Template Filter")),
                                                           "Journal Batch Name" = FIELD(FILTER("Journal Batch Filter"))));
            Caption = 'POS New Journal Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "EDI IN PRICAT Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN PRICAT Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN PRICAT Processed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "EDI IN REMADV"; Integer)
        {

            CalcFormula = Count("BET FN IN REMADV Header" WHERE("Has Error" = CONST(false)));
            Caption = 'EDI IN REMADV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "EDI IN REMADV Error"; Integer)
        {

            CalcFormula = Count("BET FN IN REMADV Header" WHERE("Has Error" = CONST(true)));
            Caption = 'EDI IN REMADV Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "EDI IN REMADV Processed"; Integer)
        {

            CalcFormula = Count("BET FN IN REMADV Header" WHERE("Document created" = CONST(true)));
            Caption = 'EDI IN REMADV Processed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "EDI IN REMADV To Process"; Integer)
        {

            CalcFormula = Count("BET FN IN REMADV Header" WHERE("Document created" = CONST(false),
                                                          "Has Error" = CONST(false)));
            Caption = 'EDI IN REMADV To Process';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "EDI Export Cont. To Export"; Integer)
        {

            CalcFormula = Count("BET FN EDI Export Handler" WHERE(Status = CONST(Export),
                                                            "Has Error" = CONST(false)));
            Caption = 'Export Container zu exportieren without Error';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407701; "EDI Export Cont. To Create"; Integer)
        {

            CalcFormula = Count("BET FN EDI Export Handler" WHERE(Status = CONST(Create),
                                                            "Has Error" = CONST(false)));
            Caption = 'Export Container to Create';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407702; "EDI Event Journal Error"; Integer)
        {

            CalcFormula = Count("BET FN EDI Event Journal" WHERE("Error Text" = FILTER(<> ''),
                                                           Finished = CONST(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "EDI Export Con To Export Error"; Integer)
        {

            CalcFormula = Count("BET FN EDI Export Handler" WHERE(Status = CONST(Export),
                                                            "Has Error" = CONST(true)));
            Caption = 'Export Container zu exportieren with Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "EDI Export Con To Create Error"; Integer)
        {

            CalcFormula = Count("BET FN EDI Export Handler" WHERE(Status = CONST(Create),
                                                            "Has Error" = CONST(true)));
            Caption = 'Export Container to Create with Error';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; PK)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}