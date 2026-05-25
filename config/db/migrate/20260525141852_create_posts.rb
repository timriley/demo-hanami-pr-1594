# frozen_string_literal: true

ROM::SQL.migration do
  # Add your migration here.
  #
  # See https://hanakai.org/learn/hanami/database/migrations/ for details.
  change do
    create_table :posts do
      primary_key :id
      column :title, :text, null: false
    end
  end
end
