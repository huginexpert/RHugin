print.RHuginClassCollection <- function(x, ...) {
  members <- class.collection.get.members(x)
  n.classes <- length(members)

  if (n.classes == 0) {
    cat("A Hugin class collection\n")
    cat("  No classes\n")
  } else {
    cat("A Hugin class collection\n\n")

    for (class in members) {
      cname <- get.class.name(class)
      cat(cname, ":\n", sep = "")

      # Iterate nodes via h_class_get_first_node + h_node_get_next
      # (same pattern as get.nodes() but using class instead of domain)
      node.names <- character(0)
      node.ptr <- .Call(RHugin_class_get_first_node, class)

      while (!is.null(node.ptr)) {
        node.names <- c(node.names, names(node.ptr)[1])
        node.ptr <- .Call(RHugin_node_get_next, node.ptr)
      }

      if (length(node.names) > 0) {
        cat("  Nodes: ", paste(node.names, collapse = " "), "\n", sep = "")
      }

      # Edges via children on class nodes (class nodes are h_node_t)
      class.node.ptrs <- nodePointersFromNames(class, node.names)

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

      # Inputs and outputs
      inputs <- get.class.inputs(class)
      outputs <- get.class.outputs(class)

      if (length(inputs)) {
        cat("  Inputs: ", paste(inputs, collapse = " "), "\n", sep = "")
      }
      if (length(outputs)) {
        cat("  Outputs: ", paste(outputs, collapse = " "), "\n", sep = "")
      }

      cat("\n")
    }
  }

  invisible(x)
}
