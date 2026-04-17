namespace BeTerna.PDM.ProcessChain.Activitie;
using BeTerna.PDM.ProcessChain.Document;
using Microsoft.CRM.Team;
table 5138715 "Process Chain Cue"
{
    Caption = 'Process Chain Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        #region Flowffilters
        field(100; "PC Responsibility Filter"; Code[20])
        {
            Caption = 'Process Chain Responsibility Filter';
            ToolTip = 'Specifies the value of the Process Chain Responsibility Filter field.';
            Editable = false;
            FieldClass = FlowFilter;
            TableRelation = "Salesperson/Purchaser".Code where("BET FN Process Chain Person" = const(true));
        }
        field(101; "PC Responsibility Team Filter"; Code[20])
        {
            Caption = 'Process Chain Responsibility Team Filter';
            ToolTip = 'Specifies the value of the Process Chain Responsibility Team Filter field.';
            Editable = false;
            FieldClass = FlowFilter;
            TableRelation = Team.Code;
        }
        field(102; "PC Overdue Date Filter"; Date)
        {
            Caption = 'Process Chain Overdue Filter';
            ToolTip = 'Specifies the value of the Process Chain Overdue Filter field.';
            Editable = false;
            FieldClass = FlowFilter;
        }
        #endregion Flowffilters

        #region Flowfields
        field(200; "Item - All open PC Tasks"; Integer)
        {
            Caption = 'Item - All open PC Tasks';
            ToolTip = 'Number of open process chain tasks for all items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27)));
            Editable = false;
        }
        field(201; "Item - My open PC Tasks"; Integer)
        {
            Caption = 'Item - My open PC Tasks';
            ToolTip = 'Number of open process chain tasks for my items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27), Responsibility = field("PC Responsibility Filter")));
            Editable = false;
        }
        field(202; "Item - My Team open PC Tasks"; Integer)
        {
            Caption = 'Item - My Team open PC Tasks';
            ToolTip = 'Number of open process chain tasks for my team items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27), Team = field("PC Responsibility Team Filter")));
            Editable = false;
        }
        field(203; "Item - All overdue PC Tasks"; Integer)
        {
            Caption = 'Item - All overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for all items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        field(204; "Item - My overdue PC Tasks"; Integer)
        {
            Caption = 'Item - My overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for my items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27), Responsibility = field("PC Responsibility Filter"), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        field(205; "Item - My Team ovrd PC Tasks"; Integer)
        {
            Caption = 'Item - My Team overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for my team items';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(27), Team = field("PC Responsibility Team Filter"), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        field(300; "Pu Ord - All open PC Tasks"; Integer)
        {
            Caption = 'Purch Ord - All open PC Tasks';
            ToolTip = 'Number of open process chain tasks for all purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38)));
            Editable = false;
        }
        field(301; "Pu Ord - My open PC Tasks"; Integer)
        {
            Caption = 'Purch Ord - My open PC Tasks';
            ToolTip = 'Number of open process chain tasks for my purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38), Responsibility = field("PC Responsibility Filter")));
            Editable = false;
        }
        field(302; "Pu Ord - My Team open PC Tasks"; Integer)
        {
            Caption = 'Pr Ord - My Team open PC Tasks';
            ToolTip = 'Number of open process chain tasks for my team purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38), Team = field("PC Responsibility Team Filter")));
            Editable = false;
        }
        field(303; "Pu Ord - All ovrd PC Tasks"; Integer)
        {
            Caption = 'Purch Ord - All overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for all purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        field(304; "Pu Ord - My ovrd PC Tasks"; Integer)
        {
            Caption = 'Purch Ord - My overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for my purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38), Responsibility = field("PC Responsibility Filter"), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        field(305; "Pu Ord - My Team ovrd PC Tasks"; Integer)
        {
            Caption = 'Purch Ord - My Team overdue PC Tasks';
            ToolTip = 'Number of overdue process chain tasks for my team purchase orders';
            FieldClass = FlowField;
            CalcFormula = count("Process Chain Ln" where(Status = const(Open), "Source Type" = const(38), Team = field("PC Responsibility Team Filter"), "Due Date" = field(upperlimit("PC Overdue Date Filter"))));
            Editable = false;
        }
        #endregion Flowfields
    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
