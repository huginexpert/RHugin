print.RHuginClass <- function(x, ...) {
  cname <- get.class.name(x)

  # Iterate nodes via h_class_get_first_node + h_node_get_next
  node.names <- character(0)
  node.ptr <- .Call(RHugin_class_get_first_node, x)

  while (!is.null(node.ptr)) {
    node.names <- c(node.names, names(node.ptr)[1])
    node.ptr <- .Call(RHugin_node_get_next, node.ptr)
  }

  cat("A Hugin class: ", dQuote(cname), "\n", sep = "")

  if (length(node.names) > 0) {
    cat("  Nodes: ", paste(node.names, collapse = " "), "\n", sep = "")
  }

  # Edges via children on class nodes
  if (length(node.names)) {
    class.node.ptrs <- nodePointersFromNames(x, node.names)
    children.list <- .Call(RHugin_node_get_children, class.node.ptrs)

    edges <- character(0)
    for (i in seq_along(node.names)) {
      kids <- names(children.list[[i]])
      if (!is.null(kids) && length(kids)) {
        edges <- c(edges, paste(node.names[i], kids, sep = " -> "))
      }
    }

    if (length(edges) > 0) {
      cat("  Edges:\n")
      for (edge in edges) {
        cat("    ", edge, "\n", sep = "")
      }
    }
  }

  # Inputs and outputs
  inputs <- get.class.inputs(x)
  outputs <- get.class.outputs(x)

  if (length(inputs)) {
    cat("  Inputs: ", paste(inputs, collapse = " "), "\n", sep = "")
  }
  if (length(outputs)) {
    cat("  Outputs: ", paste(outputs, collapse = " "), "\n", sep = "")
  }

  invisible(x)
}
