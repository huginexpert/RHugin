\name{set.instance.input}
\alias{set.instance.input}

\title{Set an Input Binding for a Class Instance}

\description{
Establish an input binding for a class instance: the actual node within the
container class is connected to the formal input node of an instantiated class.
}

\usage{
set.instance.input(class, actualName, formalName)
}

\arguments{
  \item{class}{an RHugin class containing the instance and the actual node.}
  \item{actualName}{a character string naming the actual input node in
    \code{class} that will supply data to the instance.}
  \item{formalName}{a character string of the form \dQuote{\code{instanceNode}.
    \code{formalInput}} where \code{instanceNode} is the name of an instance node
    in \code{class}, and \code{formalInput} is the name of a formal input node
    within the class that the instance represents.}
}

\details{
Input bindings connect actual nodes inside a container class to formal input nodes
of a class instance.  Both \code{instanceNode} (the component before the dot in
\code{formalName}) and the \code{actualName} node must belong to the same class.
The formal and actual input nodes must be of compatible category and kind; for
discrete nodes, they must also share the same subtype and states.

It is an error if an input binding causes a node to become a parent of some other
node more than once in the runtime domain (i.e., the actual node is bound to two
distinct input nodes whose formal class has a common child).  Such conflicts cause
domain creation to fail.

The same actual node may be bound to multiple input nodes of the same instance as
long as no double-parenting conflict arises at runtime.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_node_set_input}.
}

\seealso{
  \code{\link{set.node.input}} to designate formal input nodes on a class;
  \code{\link{hugin.class.instance}} to create an instance of a class;
  \code{\link{class.get.instances}} to list instances of a class.
}

\examples{
cc <- hugin.class.collection()

# Create a reusable class with one input and one output
fruit_class <- hugin.class(cc, "Fruits")
add.class.node(fruit_class, "apple", states = c("yes", "no"))
add.class.node(fruit_class, "pear", states = c("yes", "no"))
set.node.input(fruit_class, "apple")
set.node.output(fruit_class, "pear")

# Create a container class
main <- hugin.class(cc, "Main")
hugin.class.instance(main, fruit_class, "fruit_box1")

# Create another class that provides the input
input_class <- hugin.class(cc, "InputClass")
add.class.node(input_class, "source", states = c("yes", "no"))
set.node.output(input_class, "source")
hugin.class.instance(main, input_class, "fruits_in")

# Bind the source output clone to the formal apple input of fruit_box1
set.instance.input(main, "fruits_in_source", "fruit_box1.apple")
}

\keyword{programming}
