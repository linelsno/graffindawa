namespace missy.missy;

page 80004 CountiesPg
{
    ApplicationArea = All;
    Caption = 'CountiesPg';
    PageType = List;
    SourceTable = Counties;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'General';
                
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field("County Name"; Rec."County Name")
                {
                    ToolTip = 'Specifies the value of the County Name field.', Comment = '%';
                }
            }
        }
    }
}
