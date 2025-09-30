table 80001 Counties
{
    Caption = 'County';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; Code; Text[58])
        {
            Caption = 'Code';
        }
        field(2; "County Name"; Text[58])
        {
            Caption = 'County Name';
        }
    }
    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}
