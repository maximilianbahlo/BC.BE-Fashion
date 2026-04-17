/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5079491 "BET FN EDI Cue"
{

    Caption = 'EDI Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; PK; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(2; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(3; "Item Journal Template Filter"; Code[10])
        {

            Caption = 'Item Journal Template Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the Item Journal Template Filter.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '27.5';
        }
        field(4; "Journal Batch Filter"; Code[10])
        {

            Caption = 'Journal Batch Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Journal Template Filter"));
            ToolTip = 'Specifies the Journal Name Filter.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '27.5';
        }
        field(10; "EDI IN PRICAT"; Integer)
        {

            CalcFormula = count("BET FN IN PRICAT Header" where("Has Error" = const(false)));
            Caption = 'EDI IN PRICAT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN PRICAT.';
        }
        field(11; "EDI IN PRICAT Error"; Integer)
        {

            CalcFormula = count("BET FN IN PRICAT Header" where("Has Error" = const(true)));
            Caption = 'EDI IN PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN PRICAT with Error.';
        }
        field(12; "EDI IN ORDRSP"; Integer)
        {

            CalcFormula = count("BET FN IN ORDRSP Header" where("Has Error" = const(false)));
            Caption = 'EDI IN ORDRSP';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN ORDRSP.';
        }
        field(13; "EDI IN ORDRSP Error"; Integer)
        {

            CalcFormula = count("BET FN IN ORDRSP Header" where("Has Error" = const(true)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN ORDRSP with Error.';
        }
        field(14; "EDI IN DESADV"; Integer)
        {

            CalcFormula = count("BET FN IN DESADV Header" where("Has Error" = const(false)));
            Caption = 'EDI IN DESADV';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN DESADV.';
        }
        field(15; "EDI IN DESADV Error"; Integer)
        {

            CalcFormula = count("BET FN IN DESADV Header" where("Has Error" = const(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN DESADV with Error.';
        }
        field(16; "EDI IN INVOIC"; Integer)
        {

            CalcFormula = count("BET FN IN INVOIC Header" where("Has Error" = const(false)));
            Caption = 'EDI IN INVOIC';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN INVOIC.';
        }
        field(17; "EDI IN INVOIC Error"; Integer)
        {

            CalcFormula = count("BET FN IN INVOIC Header" where("Has Error" = const(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN INVOIC with Error.';
        }
        field(18; "EDI IN SLSRPT"; Integer)
        {

            CalcFormula = count("BET FN IN SLSRPT Header" where("Has Error" = const(false)));
            Caption = 'EDI IN SLSRPT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN SLSRPT.';
        }
        field(19; "EDI IN SLSRPT Error"; Integer)
        {

            CalcFormula = count("BET FN IN SLSRPT Header" where("Has Error" = const(true)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN SLSRPT with Error.';
        }
        field(20; "EDI IN INVRPT"; Integer)
        {

            CalcFormula = count("BET FN IN INVRPT Header" where("Has Error" = const(false)));
            Caption = 'EDI IN INVRPT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN INVRPT.';
        }
        field(21; "EDI IN INVRPT Error"; Integer)
        {

            CalcFormula = count("BET FN IN INVRPT Header" where("Has Error" = const(true)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN INVRPT with Error.';
        }
        field(22; "EDI IN ORDERS"; Integer)
        {

            CalcFormula = count("BET FN IN ORDERS Header" where("Has Error" = const(false)));
            Caption = 'EDI IN ORDERS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN ORDERS.';
        }
        field(23; "EDI IN ORDERS Error"; Integer)
        {

            CalcFormula = count("BET FN IN ORDERS Header" where("Has Error" = const(true)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN ORDERS with Error.';
        }
        field(26; "EDI IN ORDRSP Processed"; Integer)
        {

            CalcFormula = count("BET FN IN ORDRSP Header" where("Document created" = const(true)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN ORDRSP Processed.';
        }
        field(27; "EDI IN ORDRSP To Process"; Integer)
        {

            CalcFormula = count("BET FN IN ORDRSP Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN ORDRSP To Process.';
        }
        field(28; "EDI IN DESADV Processed"; Integer)
        {

            CalcFormula = count("BET FN IN DESADV Header" where("Document created" = const(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN DESADV Processed.';
        }
        field(29; "EDI IN DESADV To Process"; Integer)
        {

            CalcFormula = count("BET FN IN DESADV Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies No. of EDI IN DESADV To Process.';
        }
        field(30; "EDI IN INVOIC Processed"; Integer)
        {

            CalcFormula = count("BET FN IN INVOIC Header" where("Document created" = const(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN INVOIC Processed.';
        }
        field(31; "EDI IN INVOIC To Process"; Integer)
        {

            CalcFormula = count("BET FN IN INVOIC Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies No. of EDI IN INVOIC To Process.';
        }
        field(32; "EDI IN SLSRPT Processed"; Integer)
        {

            CalcFormula = count("BET FN IN SLSRPT Header" where("Document created" = const(true)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN SLSRPT Processed.';
        }
        field(33; "EDI IN SLSRPT To Process"; Integer)
        {

            CalcFormula = count("BET FN IN SLSRPT Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies No. of EDI IN SLSRPT To Process.';
        }
        field(34; "EDI IN INVRPT Processed"; Integer)
        {

            CalcFormula = count("BET FN IN INVRPT Header" where("Document created" = const(true)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN INVRPT Processed.';
        }
        field(35; "EDI IN INVRPT To Process"; Integer)
        {

            CalcFormula = count("BET FN IN INVRPT Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies No. of EDI IN INVRPT To Process.';
        }
        field(36; "EDI IN ORDERS Processed"; Integer)
        {

            CalcFormula = count("BET FN IN ORDERS Header" where("Document created" = const(true)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of IN ORDERS Processed.';
        }
        field(37; "EDI IN ORDERS To Process"; Integer)
        {

            CalcFormula = count("BET FN IN ORDERS Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI IN ORDERS To Process.';
        }
        field(40; "EDI OUT ORDERS"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDERS Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT ORDERS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDERS.';
        }
        field(41; "EDI OUT ORDERS Error"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDERS Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDERS with Error.';
        }
        field(42; "EDI OUT PRICAT"; Integer)
        {

            CalcFormula = count("BET FN OUT PRICAT Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT PRICAT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT PRICAT.';
        }
        field(43; "EDI OUT PRICAT Error"; Integer)
        {

            CalcFormula = count("BET FN OUT PRICAT Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT PRICAT with Error.';
        }
        field(44; "EDI OUT SLSRPT"; Integer)
        {

            CalcFormula = count("BET FN OUT SLSRPT Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT SLSRPT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT SLSRPT.';
        }
        field(45; "EDI OUT SLSRPT Error"; Integer)
        {

            CalcFormula = count("BET FN OUT SLSRPT Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT SLSRPT with Error.';
        }
        field(46; "EDI OUT INVRPT"; Integer)
        {

            CalcFormula = count("BET FN OUT INVRPT Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT INVRPT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVRPT.';
        }
        field(47; "EDI OUT INVRPT Error"; Integer)
        {

            CalcFormula = count("BET FN OUT INVRPT Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVRPT with Error.';
        }
        field(48; "EDI OUT ORDRSP"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDRSP Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT ORDRSP';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDRSP.';
        }
        field(49; "EDI OUT ORDRSP Error"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDRSP Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDRSP with Error.';
        }
        field(50; "EDI OUT INVOICE"; Integer)
        {

            CalcFormula = count("BET FN OUT INVOIC Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT INVOICE';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVOICE.';
        }
        field(51; "EDI OUT INVOICE Error"; Integer)
        {

            CalcFormula = count("BET FN OUT INVOIC Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT INVOICE Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVOICE with Error.';
        }
        field(52; "EDI OUT DESADV"; Integer)
        {

            CalcFormula = count("BET FN OUT DESADV Header" where("Has Error" = const(false)));
            Caption = 'EDI OUT DESADV';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT DESADV.';
        }
        field(53; "EDI OUT DESADV Error"; Integer)
        {

            CalcFormula = count("BET FN OUT DESADV Header" where("Has Error" = const(true)));
            Caption = 'EDI OUT DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT DESADV with Error.';
        }
        field(54; "EDI OUT ORDERS Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDERS Header" where("File created" = const(true)));
            Caption = 'EDI OUT ORDERS Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDERS Exported.';
        }
        field(55; "EDI OUT ORDERS To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDERS Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT ORDERS Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDERS To Export.';
        }
        field(56; "EDI OUT PRICAT Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT PRICAT Header" where("File created" = const(true)));
            Caption = 'EDI OUT PRICAT Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT PRICAT Exported.';
        }
        field(57; "EDI OUT PRICAT To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT PRICAT Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT PRICAT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT PRICAT To Export.';
        }
        field(58; "EDI OUT SLSRPT Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT SLSRPT Header" where("File created" = const(true)));
            Caption = 'EDI OUT SLSRPT Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT SLSRPT Exported.';
        }
        field(59; "EDI OUT SLSRPT To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT SLSRPT Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT SLSRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT SLSRPT To Export.';
        }
        field(60; "EDI OUT INVRPT Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT INVRPT Header" where("File created" = const(true)));
            Caption = 'EDI OUT INVRPT Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVRPT Exported.';
        }
        field(61; "EDI OUT INVRPT To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT INVRPT Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT INVRPT Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVRPT To Export.';
        }
        field(62; "EDI OUT ORDRSP Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDRSP Header" where("File created" = const(true)));
            Caption = 'EDI OUT ORDRSP Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDRSP Exported.';
        }
        field(63; "EDI OUT ORDRSP To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT ORDRSP Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT ORDRSP Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT ORDRSP To Export.';
        }
        field(64; "EDI OUT INVOICE Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT INVOIC Header" where("File created" = const(true)));
            Caption = 'EDI OUT INVOICE Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVOICE Exported.';
        }
        field(65; "EDI OUT INVOICE To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT INVOIC Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT INVOICE Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT INVOICE To Export.';
        }
        field(66; "EDI OUT DESADV Exported"; Integer)
        {

            CalcFormula = count("BET FN OUT DESADV Header" where("File created" = const(true)));
            Caption = 'EDI OUT DESADV Exported';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT DESADV Exported.';
        }
        field(67; "EDI OUT DESADV To Export"; Integer)
        {

            CalcFormula = count("BET FN OUT DESADV Header" where("File created" = const(false),
                                                           "Has Error" = const(false)));
            Caption = 'EDI OUT DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of EDI OUT DESADV To Export.';
        }
        field(70; "EDI IN DESADV Processed Arch."; Integer)
        {

            CalcFormula = count("BET FN IN DESADV Header Arch" where("Document created" = const(true)));
            Caption = 'EDI IN DESADV Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of archived processed IN DESADV';
        }
        field(71; "EDI IN PRICAT Line Archiv"; Integer)
        {

            CalcFormula = count("BET FN IN PRICAT Line Archive" where("Has Error" = const(false)));
            Caption = 'EDI IN PRICAT Line Archiv';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI IN PRICAT Line Archiv.';
        }
        field(72; "EDI IN INVOIC Processed Arch."; Integer)
        {

            CalcFormula = count("BET FN IN INVOIC Header Arch" where("Document created" = const(true)));
            Caption = 'EDI IN INVOIC Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of archived processed IN INVOIC.';
        }
        field(100; "POS New Journal Lines"; Integer)
        {

            CalcFormula = count("Item Journal Line" where("Journal Template Name" = field(filter("Item Journal Template Filter")),
                                                           "Journal Batch Name" = field(filter("Journal Batch Filter"))));
            Caption = 'POS New Journal Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies Unposted POS Lines.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '27.5';
        }
        field(101; "EDI IN PRICAT Processed"; Integer)
        {

            CalcFormula = count("BET FN IN PRICAT Header" where("Document created" = const(true)));
            Caption = 'EDI IN PRICAT Processed';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '27.5';
        }
        field(102; "EDI IN REMADV"; Integer)
        {

            CalcFormula = count("BET FN IN REMADV Header" where("Has Error" = const(false)));
            Caption = 'EDI IN REMADV';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(103; "EDI IN REMADV Error"; Integer)
        {

            CalcFormula = count("BET FN IN REMADV Header" where("Has Error" = const(true)));
            Caption = 'EDI IN REMADV Error';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(104; "EDI IN REMADV Processed"; Integer)
        {

            CalcFormula = count("BET FN IN REMADV Header" where("Document created" = const(true)));
            Caption = 'EDI IN REMADV Processed';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(105; "EDI IN REMADV To Process"; Integer)
        {

            CalcFormula = count("BET FN IN REMADV Header" where("Document created" = const(false),
                                                          "Has Error" = const(false)));
            Caption = 'EDI IN REMADV To Process';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37395 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(5407700; "EDI Export Cont. To Export"; Integer)
        {

            CalcFormula = count("BET FN EDI Export Handler" where(Status = const(Export),
                                                            "Has Error" = const(false)));
            Caption = 'Export Container zu exportieren without Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Export Container zu exportieren without Error field.';
        }
        field(5407701; "EDI Export Cont. To Create"; Integer)
        {

            CalcFormula = count("BET FN EDI Export Handler" where(Status = const(Create),
                                                            "Has Error" = const(false)));
            Caption = 'Export Container to Create';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Export Container to Create field.';
        }
        field(5407702; "EDI Event Journal Error"; Integer)
        {

            CalcFormula = count("BET FN EDI Event Journal" where(Finished = const(false),
                                                    "Has Error" = const(true)));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the EDI Event Journal Error field.';
        }
        field(5407703; "EDI Export Con To Export Error"; Integer)
        {

            CalcFormula = count("BET FN EDI Export Handler" where(Status = const(Export),
                                                            "Has Error" = const(true)));
            Caption = 'Export Container zu exportieren with Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "EDI Export Con To Create Error"; Integer)
        {

            CalcFormula = count("BET FN EDI Export Handler" where(Status = const(Create),
                                                            "Has Error" = const(true)));
            Caption = 'Export Container to Create with Error';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Export Container to Create with Error field.';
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