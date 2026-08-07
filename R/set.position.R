set.position <- function(domainOrClass, node, x, y) {
  node.ptrs <- nodePointersFromNames(domainOrClass, node)
  .Call(
    RHugin_node_set_position, node.ptrs[node],
    c(x, y)
  )
  invisible()
}
