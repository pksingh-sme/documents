#!/usr/bin/env python3
"""
Prompt Metadata Validation CLI

This script validates prompt metadata files against the defined schema.
"""

import json
import sys
import argparse
from jsonschema import validate, ValidationError
import os

def load_schema(schema_path):
    """Load the JSON schema from file."""
    try:
        with open(schema_path, 'r') as f:
            return json.load(f)
    except FileNotFoundError:
        print(f"Error: Schema file not found at {schema_path}")
        sys.exit(1)
    except json.JSONDecodeError as e:
        print(f"Error: Invalid JSON in schema file: {e}")
        sys.exit(1)

def load_prompt_metadata(file_path):
    """Load prompt metadata from JSON/YAML file."""
    try:
        with open(file_path, 'r') as f:
            if file_path.endswith('.json'):
                return json.load(f)
            elif file_path.endswith(('.yaml', '.yml')):
                import yaml
                return yaml.safe_load(f)
            else:
                print(f"Error: Unsupported file format for {file_path}")
                sys.exit(1)
    except FileNotFoundError:
        print(f"Error: Prompt metadata file not found at {file_path}")
        sys.exit(1)
    except (json.JSONDecodeError, yaml.YAMLError) as e:
        print(f"Error: Invalid format in prompt metadata file: {e}")
        sys.exit(1)

def validate_prompt_metadata(metadata, schema):
    """Validate prompt metadata against schema."""
    try:
        validate(instance=metadata, schema=schema)
        return True, None
    except ValidationError as e:
        return False, str(e)

def main():
    parser = argparse.ArgumentParser(description='Validate prompt metadata against schema')
    parser.add_argument('prompt_files', nargs='+', help='Prompt metadata files to validate')
    parser.add_argument('--schema', default='prompt-metadata-schema.json', 
                        help='Path to the JSON schema file')
    
    args = parser.parse_args()
    
    # Load schema
    schema = load_schema(args.schema)
    
    # Validate each prompt file
    all_valid = True
    for prompt_file in args.prompt_files:
        if not os.path.exists(prompt_file):
            print(f"Error: File not found: {prompt_file}")
            all_valid = False
            continue
            
        print(f"Validating {prompt_file}...")
        metadata = load_prompt_metadata(prompt_file)
        is_valid, error = validate_prompt_metadata(metadata, schema)
        
        if is_valid:
            print(f"  ✓ {prompt_file} is valid")
        else:
            print(f"  ✗ {prompt_file} is invalid: {error}")
            all_valid = False
    
    # Exit with appropriate code
    if all_valid:
        print("\nAll prompt metadata files are valid!")
        sys.exit(0)
    else:
        print("\nSome prompt metadata files are invalid!")
        sys.exit(1)

if __name__ == '__main__':
    main()