# TanStack Table + shadcn Examples
## Column Definition (columns.tsx)
```tsx
"use client"
import { ColumnDef } from "@tanstack/react-table"

export type User = { id: string; name: string; email: string; status: "active" | "inactive" }

export const columns: ColumnDef<User>[] = [
  { accessorKey: "name", header: "Name" },
  { accessorKey: "email", header: "Email" },
  { accessorKey: "status", header: "Status", cell: ({ row }) => <span>{row.getValue("status")}</span> },
]
```
## DataTable Component (data-table.tsx)
```tsx
"use client"
import { flexRender, getCoreRowModel, useReactTable, type ColumnDef } from "@tanstack/react-table"
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table"

interface DataTableProps<TData, TValue> { columns: ColumnDef<TData, TValue>[]; data: TData[] }

export function DataTable<TData, TValue>({ columns, data }: DataTableProps<TData, TValue>) {
  const table = useReactTable({ data, columns, getCoreRowModel: getCoreRowModel() })
  return (
    <Table>
      <TableHeader>
        {table.getHeaderGroups().map((hg) => (
          <TableRow key={hg.id}>
            {hg.headers.map((h) => <TableHead key={h.id}>{h.isPlaceholder ? null : flexRender(h.column.columnDef.header, h.getContext())}</TableHead>)}
          </TableRow>
        ))}
      </TableHeader>
      <TableBody>
        {table.getRowModel().rows?.length
          ? table.getRowModel().rows.map((row) => (
              <TableRow key={row.id}>{row.getVisibleCells().map((cell) => <TableCell key={cell.id}>{flexRender(cell.column.columnDef.cell, cell.getContext())}</TableCell>)}</TableRow>
            ))
          : <TableRow><TableCell colSpan={columns.length} className="h-24 text-center">No results.</TableCell></TableRow>}
      </TableBody>
    </Table>
  )
}
```
## Sorting
```tsx
const [sorting, setSorting] = useState<SortingState>([])
useReactTable({ state: { sorting }, onSortingChange: setSorting, getSortedRowModel: getSortedRowModel() })
// Column header
{ accessorKey: "email", header: ({ column }) => (
  <Button variant="ghost" onClick={() => column.toggleSorting(column.getIsSorted() === "asc")}>
    Email <ArrowUpDown className="ml-2 h-4 w-4" />
  </Button>
)}
```
## Filtering
```tsx
const [columnFilters, setColumnFilters] = useState<ColumnFiltersState>([])
const [globalFilter, setGlobalFilter] = useState("")
useReactTable({ state: { columnFilters, globalFilter }, onColumnFiltersChange: setColumnFilters, onGlobalFilterChange: setGlobalFilter, getFilteredRowModel: getFilteredRowModel() })
<Input placeholder="Search..." value={globalFilter} onChange={(e) => setGlobalFilter(e.target.value)} />
```
## Pagination
```tsx
const [pagination, setPagination] = useState<PaginationState>({ pageIndex: 0, pageSize: 10 })
useReactTable({ state: { pagination }, onPaginationChange: setPagination, getPaginationRowModel: getPaginationRowModel() })
<Button onClick={() => table.previousPage()} disabled={!table.getCanPreviousPage()}>Previous</Button>
<span>Page {table.getState().pagination.pageIndex + 1} of {table.getPageCount()}</span>
<Button onClick={() => table.nextPage()} disabled={!table.getCanNextPage()}>Next</Button>
```
## Row Selection + Actions + Visibility
```tsx
// Row Selection
const [rowSelection, setRowSelection] = useState({})
useReactTable({ state: { rowSelection }, onRowSelectionChange: setRowSelection })
{ id: "select",
  header: ({ table }) => <Checkbox checked={table.getIsAllPageRowsSelected()} onCheckedChange={(v) => table.toggleAllPageRowsSelected(!!v)} />,
  cell: ({ row }) => <Checkbox checked={row.getIsSelected()} onCheckedChange={(v) => row.toggleSelected(!!v)} />
}

// Row Actions
{ id: "actions", cell: ({ row }) => (
  <DropdownMenu>
    <DropdownMenuTrigger asChild><Button variant="ghost" className="h-8 w-8 p-0"><MoreHorizontal /></Button></DropdownMenuTrigger>
    <DropdownMenuContent align="end"><DropdownMenuItem>Copy ID</DropdownMenuItem></DropdownMenuContent>
  </DropdownMenu>
)}

// Column Visibility
const [columnVisibility, setColumnVisibility] = useState<VisibilityState>({})
useReactTable({ state: { columnVisibility }, onColumnVisibilityChange: setColumnVisibility })
```
