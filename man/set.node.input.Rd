\name{set.node.input}
\alias{set.node.input}

\title{Set Nodes as Inputs to Their Home Class}

\description{
Designate one or more nodes as formal input nodes of their home class.  Input
nodes define the external data that must be supplied when instances of the class
are created.
}

\usage{
set.node.input(class, nodes)
}

\arguments{
  \item{class}{an RHugin class containing the nodes to be designated as inputs.}
  \item{nodes}{a character vector naming one or more nodes in \code{class}.}
}

\details{
A node may be marked as an input if it is not an instance node, is not already an
output node, and has no parents.  Once a node is an input, parents cannot be added
to it.

For DBN classes, input nodes must not belong to a class containing temporal
clones.

It is most efficient to specify the interface of a class before creating instances
of it, because changes to the interface (inputs and outputs) can propagate to all
existing instances.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_node_add_to_inputs}.
}

\seealso{
  \code{\link{get.class.inputs}} to retrieve the input nodes of a class;
  \code{\link{set.node.output}} to designate nodes as outputs;
  \code{\link{set.instance.input}} to bind actual inputs to formal inputs on instances.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
add.class.node(c1, "B", states = c("b1", "b2"))

# Mark A and B as input nodes
set.node.input(c1, c("A", "B"))

inputs <- get.class.inputs(c1)
}

\keyword{programming}
