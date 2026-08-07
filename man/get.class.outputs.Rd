\name{get.class.outputs}
\alias{get.class.outputs}

\title{Get the Output Nodes of a Class}

\description{
Retrieve the list of output nodes associated with an RHugin OOBN class.  The
output nodes form part of the interface of the class and are used to expose
internal results so that they can be connected to other parts of the network.
}

\usage{
get.class.outputs(class)
}

\arguments{
  \item{class}{an RHugin class.}
}

\details{
Nodes in a class are designated as output nodes via \code{\link{set.node.output}}.
An output node must not be an instance node and must not already be an input
node.  Output clones corresponding to each output node are automatically created
for every instance of the class, allowing external connections to those outputs.
}

\value{
A list containing the output nodes of \code{class}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_get_outputs}.
}

\seealso{
  \code{\link{set.node.output}} to designate a node as an output;
  \code{\link{get.class.inputs}} to retrieve the input nodes of a class;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
add.class.node(c1, "B", states = c("b1", "b2"))

# Mark B as an output node
set.node.output(c1, "B")

# Retrieve outputs
outputs <- get.class.outputs(c1)
}

\keyword{programming}
